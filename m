Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484623;
	b=DxcmL3ifideMBj88ZoL2yur2bunwRJrCdF6FJT9O7NCBcxqn+3vtgvnc5+ZVGGajY8Mu
	 L3LxKuQi35EuyIkuTn2OJFv5rtIfWiyNc02NgbI+NkQjJKxZnuYoPnyjTjV5GKULLNlet
	 nY593AHNXovu2GLcaDYsK6emvaZyqLGhMU57uSglLDnxE5mAH25gXmHhymmuijdaD6hSk
	 OyAI+JM8ZSghISRWk/MV0ghcnP15AL1Ybwo/sU/zF3o3DxhVlrRQyZKDcXll/VJQvxI80
	 DciNmKm9RKYNIXPl23wu9Kqc+I+w9WCLUJ5orZP2/aGpoq52rFcP67fdC7+wcFVn+cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4P6caD+yEyG+7ZHcWH9p1JYnvl07e1E8jV29met4qeU=;
	b=F7upR0QHDgeIxoJ/S+QY8YO7jmpbvNYPkOBnThLo9XMlzHrNVTXHjhQVMNoagOAbo+3M
	 1xN1y+Lcm8ye+nR85F48Eax3kgsHI3fJ7U25Y6lKTiXw2RmcWObvsIZIZYNFruq2ANBC0
	 9fUGnsPF+028J6lgkSoBo0CBH64C/m0e8EL0PhxP8VpuBSbaZ3YaOH2bTO9iBEY8i5UIR
	 mahLGNyGObjcHsyYlSjEL1CWTYmrYFxmJK9JINAFXjqeh4m1aHuK/lBO6mG5h7CIUxj34
	 EXyiefZPNIjpW2qRgKEX25KFw7Y/s8zcE6eWHUjIIsgvvJLhYkmkSxrsR+IYmz73C/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWcsNVlp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F2B606A31D
	for <v9fs@lists.linux.dev>; Thu, 17 Dec 2026 05:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWcsNVlp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FCE91F00936;
	Thu, 17 Dec 2026 05:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484623;
	bh=4P6caD+yEyG+7ZHcWH9p1JYnvl07e1E8jV29met4qeU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BWcsNVlpa4apLvIsRuzjJgWBh1RcAY8QKtZDMr0WzEUVkSlnqY0lUGCdtgMJZgqTc
	 8Y81B0x7K5A5wY8I3tu8/WR6iQN8sMDszQ6DIXmH7P0A7NVBgqsEyn9SNRPIoy0raO
	 erxgKLqux/8s+/lZdsCCzWV50tEfAojWHtj+x/EVnLzPSk4WS0trRaWgCR/Ye0+rzc
	 GDmzI8hov6FWRG+MR3GN3W2JibC8QY7wrGXbXnwYXXRcEfyvzYDJjTl714u7GSS4Yp
	 LF+9Xt1q4M4nJOSu+xOJFLAy8e60HUQ2O5ZuXHGcjcU1NbbvgKNXRIDV+Qjxqojt9f
	 kc38q/z3SF1wA==
Message-ID: <sashiko-outbox-274499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p: fix use-after-free of cachetag in caches_show()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261217051211.288485-2-choam2426@78researchlab.com>
References: <20261217051211.288485-1-choam2426@78researchlab.com>
 <20261217051211.288485-2-choam2426@78researchlab.com>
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
Date: Thu, 17 Dec 2026 05:17:00 +0000

> v9fs_session_close() frees v9ses->cachetag, uname and aname, and only
> then takes v9fs_sessionlist_lock to remove the session from
> v9fs_sessionlist. caches_show() walks that list under the same lock
> and prints each session's cachetag with "%s". A read of
> /sys/fs/9p/caches that runs while an fscache mount with a cachetag is
> being unmounted can therefore find the session still on the list and
> print the freed string:
>=20
>   BUG: KASAN: slab-use-after-free in string+0x376/0x420
>   Read of size 1 at addr ffff888002bdde80 by task f2-repro/89
>   Call Trace:
>    string+0x376/0x420
>    vsnprintf+0x3ad/0x1660
>    vscnprintf+0x12/0x30
>    sysfs_emit_at+0x129/0x130
> [ ... ]
>=20
> Fixes: 60e78d2c993e ("9p: Add fscache support to 9p")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217051211.2884=
85-2-choam2426@78researchlab.com?part=3D1
