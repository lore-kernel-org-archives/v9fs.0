Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484456;
	b=4lRs604biLsYncw+VN3b1YxeJBleUVBrQpsbTbNF0pSRjtM0Ii+XWoEglQ4gTDETaxcQ
	 0wYqd4XAphA1it1kVuJp8uDYp8x8TVXz8QKGv8U4H67fn2TrksYnS0BVODrStLkrgCBS9
	 LwfvtJwW0R3V4sauLW+bsaYySktJC3EaDPR4ZPNmtZQ/v7DKRlxF9nokQ9ftbl2URKFa1
	 iFTmTko6y49ff/JZZvlWi8XwWDAzBfVs8gE5bJc9mlv8twW2tPiD6IaYI7MM6ay3v/MP5
	 GNqCJhLDRrqoM+JkvHS72PJ361xVi+QghcxyLpNcK0io4a93SLZ6zDoNBPks6YWPdAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gbiSuPW3shXMYkb8aoEzU12uE5rXs0tc8nXSJb7VjNE=;
	b=FNAJfvg5FsdB8DL1+fvcRYN5TEYfnSy7NzL+DkkNepdfgIrgBcGDJkMziRqO6wKBt05D
	 4LIPiL77Md+6tCx1dWF8L0anGDuZuSFb8LJuVo8pW7TB/r59tmuHtu/kpkLYHoB8nUFQP
	 tnGixGs0I3vNTAbAPoml0youdp9GasgtxiLdcxpt58EUPD2M+PK16FwNGZNqd0kiP2Tix
	 vl5ZJ4MCRos3SHbjbSF482c6xWBGlsuobCVvpDRMoJhkPY2Apd78GeZ9uPFPYdbvW4E+X
	 97owJk8YRkhqxAGeVWY/ZtOEsKmw2wLJjbM04A+Z5FJ7CIo46HlzVGlZn/3dMueBNAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jv9Zq7zt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE284606A31D
	for <v9fs@lists.linux.dev>; Thu, 17 Dec 2026 05:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jv9Zq7zt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499FD1F00936;
	Thu, 17 Dec 2026 05:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484456;
	bh=gbiSuPW3shXMYkb8aoEzU12uE5rXs0tc8nXSJb7VjNE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jv9Zq7ztrmIGOxn786SazyWfPRDyHppW4q1sfvQlqQ1HFpiDNmZHaPmYQTbsHPTkY
	 QX1BcUoqfzTPi+BKE+HD5JRsmZmYJSsKTYiPTLVpGyPzbGbGSBRMYSu2gWbOo62Nnw
	 +9LOyGNI9skTe1eC+fIvHMYMKhr9jnX7DRBCltyMJagLtTtxf6QZnJBYh8FbfAJzbi
	 jkb2n4N8T7QZgDcFwTaclT42+ZeHmdgKXFECcYT18e7ZWXPjpJHGuE3UbGUjmEUjQz
	 ENGjCgHEtlkmSJzKqcKlOSeYwgaet0ab2z6TzY8jWbVuLMUd8Lh1lPKlxYihDNX2bL
	 oV0PxAo11sKig==
Message-ID: <sashiko-outbox-274494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p/trans_virtio: fix request refcount underflow on
 interrupted ring wait
Reply-To: sashiko-reviews@lists.linux.dev
To: 78syh <choam2426@78researchlab.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261217045621.287964-1-choam2426@78researchlab.com>
References: <20261217045621.287964-1-choam2426@78researchlab.com>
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
Date: Thu, 17 Dec 2026 05:14:15 +0000

> From: Yonghun Shin <choam2426@78researchlab.com>
>=20
> p9_virtio_zc_request() marks the request REQ_STATUS_SENT before it
> tries to add it to the virtqueue. If the ring is full, it sleeps in
> io_wait_event_killable() waiting for ring space. When that wait is
> interrupted by a fatal signal, the request was never queued, so the
> error path drops the transport's ("reply") reference because no reply
> will ever come.
>=20
> The caller, p9_client_zc_rpc(), then sees -ERESTARTSYS on a connected
> client and calls p9_client_flush(). Since the status is still
> REQ_STATUS_SENT, p9_client_flush() calls p9_virtio_cancelled(), which
> drops the same reply reference a second time. The caller finally drops
> its own reference in the reterr path, so the request takes three puts
> for two references:
> [ ... ]
>=20
> Fixes: 728356dedeff ("9p: Add refcount to p9_req_t")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217045621.2879=
64-1-choam2426@78researchlab.com?part=3D1
