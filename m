Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336131;
	b=5Bi35O4YIY3PUk0DDrZHjOvjosshaqRtw2CY9+iXXU3vDidiXhhTE7zgr+KtMP56oUMT
	 xBxLBXvJxSHKAXNMnup73vTXkb6DDIzlF1iZ/6ssiNVtqI+QBjDpSw8sufqreoo+PCdeI
	 ZwkUZ66YsZxvOU0Z3bb2Bf8wP7sdPpLjv5oDWmhDc3CSxisGZN+s2NfVnZlvBQHs2hklv
	 Fha6qXU87qySKfFVElEOFxVJfEs/kLcDJiwOvtcHOSWm43FJzcLPVFZjp7LPPyC7G3yb6
	 rYDbW+59eU3QQ6x7ugGegqB5rjIh67/ykca2yfLv8+eZGj6+hkjnD8OKbN3odmguuyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YdPEyzoA6bgSPSKDO/B3J+xdg9RIL2OKEqGye0S8KPg=;
	b=Altby5v/sMNOiY5Sso68z7IbTTv9r5i6e1F/Bx2gpWb1C6iviY/fzP5GCPRBFyKnJ/xZ
	 UzJfPW5EYbP8jBVnVuscB15f8pMpMJctwaLdgxmdvd2jHNrianIFqwTBtqhKz8Ycd5bVl
	 f/ZYdC25KuzC/bV1+0Z8wdq3JZt6UTr2LFEwOLiemJekuYC3Sts+gN8kHoPf9Dty/tpDr
	 pcbVDkO14tsSvx7BWi3aE60XpVO+OzbtxgZgVPNLA61rUOLba32B0BZKd0+C0djTTLxL2
	 hEpv0H+8pbXvWNE64Rp3JMLfTZXEj9/v4VlDgIKhy7Xf8zmUFo1C74Cu5bjANT8xscg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7cqAcFF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914F2606A322
	for <v9fs@lists.linux.dev>; Thu,  3 Dec 2026 22:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7cqAcFF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C4841F000CE;
	Thu,  3 Dec 2026 22:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796336131;
	bh=YdPEyzoA6bgSPSKDO/B3J+xdg9RIL2OKEqGye0S8KPg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R7cqAcFFELsyXQbAVK0AhxJkpMtgNuWeL1V9U6vAfkoFBmGkxYV9rjFJCuHwcM/cZ
	 JyFCORqAU8xTd9YCrrlmRDL3LhZ2i1Pt7hQN5NdLXtEOUEZy2c1BKEfkE5hctJ8TyG
	 m4F9g6LWUsMXu/lK3EHCGL+baMSgPOt3MKWTzgeya1/9NE3HYLQKkFo0DME4ergrnR
	 aDrvRpLuL7umgsp4WT7N8j3V3PMbtwWDvd3jI4V5FH/mVV2Mckk75vyuqbQefUkmQj
	 o6LoNw9C9KRMYboNYZwbL0Ylrs6xjLAmXbrh3OdtAwIa0DwPoJt98oBHpLtOmhKmnr
	 eSw8S05zf6x5w==
Message-ID: <sashiko-outbox-248735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p/trans_virtio: reset device before deleting virtqueue
 on probe failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261203215847.2322040-2-oss.patchbox@gmail.com>
References: <20261203215847.2322040-2-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 22:15:30 +0000
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list

> When p9_virtio_probe() fails after finding the virtqueue, it deletes the
> queue without resetting the device, and the virtio core does not reset it
> after a failed probe either. On virtio-pci modern the queue then stays
> enabled, so every later probe of the device fails in setup_vq() with
> -ENOENT and the share can no longer be mounted. Reset the device before
> deleting the virtqueue, as p9_virtio_remove() does.
>=20
> Fixes: 97ee9b025740 ("net/9p: Use the tag name in the config space for id=
entifying mount point")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203215847.2322=
040-2-oss.patchbox@gmail.com?part=3D1
