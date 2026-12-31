Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732716;
	b=BH4COOaEPe4P+hCvvXgqGdQC+PRtHxNJ4DM+/FbMScCHWxYJfPiGMv7BHeLdMFdg1LcD
	 6I9KvOJPRcaoJZiawgnmVydp4V3LF7ASlLEmOB9YupZL6qemu1FInrurU2noqjH3pWpqS
	 ck9QwIg0MhHJ2boooZjGqkJdG6QmZmNeH2u14VB+McnrOM4r3rY/KzoBCbJ9Yyhg4Ma2E
	 46vA4txXhJiVNvsxOppKKJxnXfpaTsmd10HnSx+Ki1lnv4ZHkIjlXJ9zMmsdQi7DPX83d
	 7MoSVF3i2VfU9siavxi0LlyYPv7QaskKC6IOZ0gHLpcNV4tHdlFOs+dXsWhXBjULX5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T9xcbtBc8ZXe/MKvDRevwwfpPj2J0hIBH7A6hgPcMH0=;
	b=4XPz/OaH9gpPW+H13/nwGxycytR2IAArxckCnBg88lSwhD5VrtXW5PEIZ62ucuE979kO
	 l63KqSa1TsSHb4PaD8R6NmCJ2C8K0HSGYAVMh4VLlZ37edLEL4dB0pZF3S84XFRhSnM2x
	 Q/sE2finzUr48Ca+5N9ma+YoGzjKp46GxC+WjfmvO4Ti9qXYIXPDeg+7slvNE4xbCdvnY
	 A9vTvH0FxxYY9Z42QqoHOY2pjyfXh2YkKUYEDB6Esdy80kyvOqM+nyqlkBI+hyMyw01cz
	 MRIk9cnHMjNqseVNV/E5mXVkBwgnSGkdyRpNrV6cEQSyj/UQHDQkyFkQWlDeX9yKK3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REdX2O9e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEA1606A31F
	for <v9fs@lists.linux.dev>; Thu, 31 Dec 2026 15:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REdX2O9e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4EFC1F000C4;
	Thu, 31 Dec 2026 15:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798732716;
	bh=T9xcbtBc8ZXe/MKvDRevwwfpPj2J0hIBH7A6hgPcMH0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=REdX2O9eCxahQlAmHmqtfubNm1gJZ83DVeCWnA1Ouht3h2YP97wThMWW04x8ZhwJG
	 ZMzdmmp6VS8bsx3o81sdy5STanpNCFWU4Nu3iyge3cJtubrSqygbj671ycqWA20pm7
	 5eG/3Bd2MdCRVVcnJzhBq4K4AmfXDH7Lc7xem74zFop6EpyCaZ57yFz9dSe6YjkJq7
	 3nI49obv6Q/fv9N9Ld0C1EzdPwpdIcU/kMKwoWlf7XCFjrKMJY4pVSffUD7S25ggxm
	 0C6OO72wIToTWkBszlCaM891ZaDc7B44WaGoTQYacbKaoKRsULxK6zWqzrxBxU8Vx4
	 0/3sy3gTCZrow==
Message-ID: <sashiko-outbox-294085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] net/9p: batch bvec pages in zero-copy reads and
 writes
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261231154109.1750431-2-chenxiaosong@chenxiaosong.com>
References: <20261231154109.1750431-1-chenxiaosong@chenxiaosong.com>
 <20261231154109.1750431-2-chenxiaosong@chenxiaosong.com>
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
Date: Thu, 31 Dec 2026 15:58:35 +0000

> From: ChenXiaoSong <chenxiaosong@kylinos.cn>
>=20
> Netfs builds one bvec per user page for unbuffered I/O.
> iov_iter_get_pages_alloc2() stops at the first bvec, forcing one
> synchronous RPC per page.
>=20
> Use iov_iter_extract_pages() to batch multiple pages in one RPC.
> Netfs keeps the pages pinned, so no extra page references are needed.
>=20
> Memory Savings:
>=20
>   Request                         Before (B)  After (B)  Reduction
>   Headers per 128 KiB read/write  262,144     8,192      96.88%
>=20
>   Each RPC allocates two 4 KiB header buffers.  The 9p request
> [ ... ]
>   Read       128 KiB  123.09          2,088.64       1596.80%
>   Write      1 MiB    121.45          2,022.31       1565.11%
>   Read       1 MiB    123.48          2,229.39       1705.40%
>=20
> Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231154109.1750=
431-1-chenxiaosong@chenxiaosong.com?part=3D1
