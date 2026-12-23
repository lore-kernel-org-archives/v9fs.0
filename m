Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003488;
	b=JGS123r6AhvZ5ZcJAaViHHUvnEV6Y5jtPvHMJrAGntwka88RJSp/M7aWRLj4CYDqguNQ
	 eINMMeo6LSfWYiPW4xhMTucdKepG37Okanx9LV9rDjkPbJe4SFdNjb7kYWlD7x339QQro
	 rGE8T+brr4mk1BC3ioMnlQNCtoices5TRHpLl9mZhTXX3mIWDeHaXuFt0xxXurY/6cyXF
	 JTJDVwKJDJNkpyryUSGbdKtaza0aIeqg0T7V4FhKKALfb3nRlR5fAWyK1+n+nKN/LdTLt
	 l22Vf6Dq06bL3YWYK7Jfc0WiPDll6GBGjKoMW3XpajGulVMnHu1UlNSznr5CuB/Cfag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003488;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q/JtZjIzGHWU7nCxtH2i3ys4XS6jhNn5jFpELN5Rvms=;
	b=CsfDJ6ZrlGWiaL8WNAHcUPUQLA7RR3pqbNfaM9YKah3b+tg8/eBp9330A8nqo9CKZIyV
	 WF41EleDRjkpcq02UQjQjULy+zZRe7jP+KlWFA3YJvSqyfEWchuCHHSpVWx1M5sgDAxrb
	 YKPcmcDcQvXFT8BFELd1c4jjvIrX+mFUi6tSq2ngaIeCi37AtIuwMYTOJpt1tlP/Z8YbC
	 luPQeRRdsogyATXhapxN+ErYLr/i5zXO9jf3GFMQjdSjHdhfarNpqJZ0HGWSgGBSc7LZQ
	 gZ/RUPxaQIusQcCZeJpXSGHSaQzIUGViMT5v37yu8aB7aFWQsGffQowW/Eog94EWoqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7XlrOkJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389F4606A31A
	for <v9fs@lists.linux.dev>; Wed, 23 Dec 2026 05:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7XlrOkJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD1F51F000DA;
	Wed, 23 Dec 2026 05:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798003488;
	bh=Q/JtZjIzGHWU7nCxtH2i3ys4XS6jhNn5jFpELN5Rvms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H7XlrOkJCRt+FWGP9CEqS8lp8xRDIn7aGjR6ai2B7sFU9exZ/AnQgO8hAY78qOKoG
	 kwWuiVih160tzhey5d5+TWVoVAUdDDBvtIy85/O/dR+i7lP+LKPZWN037B7GIhaGlB
	 MJsFVdoaPRQezftqggpZmrrGSkt3V+sViGkqRANoK33Zzs9vSShVcWi2NRhA11X/xN
	 8welibiumKl5ipJ5vA756Q4I+IabNZrCbKXbqThst2CZ7lDNAUpGjTJzpPulaF7Ud4
	 oCQnZ2xCdOvZ3yU17QvadTW+5Yt0AlrYayI3S32rCTyiqyczXEbmB6WdYy+TWQ9j/P
	 2MGlJcjH4Ebew==
Message-ID: <sashiko-outbox-285563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p: validate Rwalk qid count before allocating
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261223051730.632411-1-shawnq1@163.com>
References: <20261223051730.632411-1-shawnq1@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 05:24:47 +0000

> A 9P server can return an Rwalk response whose 16-bit QID count is much l=
arger
> than the QID payload present in the PDU. p9pdu_vreadf() currently allocat=
es an
> array using that count before attempting to read any QIDs. A 9-byte Rwalk=
 with
> nwqid set to 65535 therefore triggers a 1,048,560-byte allocation before =
the
> first QID read fails with -EFAULT.
>=20
> Check that the remaining PDU contains a complete 13-byte wire QID for eve=
ry
> advertised entry before allocating the array.
>=20
> Fixes: ace51c4dd2f9 ("9p: add new protocol support code")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223051730.6324=
11-1-shawnq1@163.com?part=3D1
