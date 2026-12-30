Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662860;
	b=oiLkIE+PxXAjCnQ8XxRpoWsy//x2kQGGTBmDRKeY4i+tTWEZuPc5jNg1yzK4KvNmxJcc
	 gBjo4uiiCZllh0WI6MuFuYwa42v84chzA5BpJ9tOXvqjz/D34Ej0m854yM5BXwPagTCun
	 kd7ylDwhGKuh901O0MJeqU3fZoO/7iT5CJASkrjCld31zuGL5VAzrgSdjdvt7SQPSRc39
	 7xWFRnXBgk0Zbs4uP1TH1bzggQw7c4A1hNLLV+UBap7CCsKpX+F5JVtlkffRlHV+qV6HX
	 QQrpqimHNDCgm5URV6ONXPI5SN9GD55OV+4lx0PJXhwJc6YjPtwpf0/iZ+89RFKw+tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662860;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RtvS9giGgntnf4rfehlJQEAIxRSqcUy27rdag2NvzhI=;
	b=e4QRz2uoslx6sp18wiRaYUPZgMQasBX+m23F+a8X61MsAmklHTn5zKCkjdTCxWGKXTtq
	 FVksHwrXy2+qs6vxzvwOuIj3yiyloCscjerTUopQ9NeUs+0YpwevYlbViuv/tR3LI5/0k
	 iFV3KvpOBDjmNjy8S/apVCROovzLYD5Tjy/CAjuHKfRPYyh7+7XPkms3ZUxOKPZe4yJMM
	 K7FdhFfaxnGhuVRys8Tkqi/7bs1dr9gMeAFpTfjFQnsowXnMbXCGkiUb1yyP0CCO8AKVe
	 NOzBxxy3g+/fq0OnxIIYFz/GBDxuf7uUHzEJ/++uMLXOWKkYQEE92YP4oxFsGqZgtbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fx0xTwUS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98ECC606A31F
	for <v9fs@lists.linux.dev>; Wed, 30 Dec 2026 20:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fx0xTwUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A7C1F000DA;
	Wed, 30 Dec 2026 20:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798662860;
	bh=RtvS9giGgntnf4rfehlJQEAIxRSqcUy27rdag2NvzhI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fx0xTwUSMIQvjePNohea0va16H34TyTNvjzFouWx2l3Ej7z2wWWQfVOx9OMhxLq6k
	 6wE1xvTkBxfC/6yhsbj8z8vA7qi8MzfBMhV/eoUw1B74HqaA9scAQ8uRhE+dc5CG1P
	 j9Yc1A5dRv1Es2aGt3828xsT6fwyFj8sAsgPzkjUMjU0kB02kA6VFEz1g4WVLnqVIt
	 xZKT5NlUzH3gpe77eYpshN4bbn5esvCIfwPWNc7bl/MKu2xZo5PJ6aERX+5On5tzbz
	 lxcZHCY4v2GsEpAJS2zFpKbEy53R5mhW1mi2Y2poB7HpgRaKDmRVGUzPThMNfriEdQ
	 EZho3vItXja6A==
Message-ID: <sashiko-outbox-293296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p/xen: grant each ring page by its own frame
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kavitha Daula" <kavi@edera.dev>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261230202354.48797-1-kavi@edera.dev>
References: <20261230202354.48797-1-kavi@edera.dev>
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
Date: Wed, 30 Dec 2026 20:34:19 +0000

> xen_9pfs_front_alloc_dataring() looks up the frame of the first data page
> and grants the frames that follow it for the other pages. The pages come
> from alloc_pages_exact(), so they are contiguous in the guest's physical
> address space, but in a PV guest the machine frames behind them can be
> anywhere. The backend then maps the wrong frames, or fails to map them.
>=20
> A PV guest can get into this state by ballooning down and up again. With
> xen-9pfsd as the backend, mounting a share then hangs, and the daemon
> logs:
>=20
>   xen-9pfsd: 1.0 specified illegal request length 0
>=20
> Look up the frame of each page instead. This doesn't change anything for
> guests other than PV, where the frames are always contiguous.
>=20
> This patch and its changelog were prepared and tested with Claude Code.
>=20
> Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kavitha Daula <kavi@edera.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230202354.4879=
7-1-kavi@edera.dev?part=3D1
