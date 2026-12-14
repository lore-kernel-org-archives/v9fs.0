Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269657;
	b=cG1lTwBr0ysKUk34bI/fAHOXmNsNn/LgBT7FF5j0/9EkrGDImU2riT89+JYLo6s1Pjue
	 MJYdOMwrEcDf2IA6J4PNyJ+66X/LI4rMZXO9Gei9ewFUfQ6vj57uv/YpYOXNA4OGxOYC4
	 hxZitLtdiwB3qsL+d8+rlBoEjuPjIAT/dNkZrrbdxPbJjiQzHwDX9lFIAZD9kJbLkmHaP
	 DDccL23ysGpv+/qp46ZpzsrWvXjT4WW17/G7XxiK09vnUbabs+WZ2SIrtXi9xVtLQTXdz
	 98YtD9N2x16/Gs+2acnte7V3U2egaiUepLny4GBx3y6dfY1KCTvqv9G04CoeRvk0zuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269657;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4o1dE1F+q8o5J3q6uiIQDLhpKAtOwROoWWdFrA4YQ3M=;
	b=zF4lDnWLSgCq05P9ggOjsA70yQidOSPhbG+3DCIsnn14s7fpLAEWYcURklYw5lXjBUSC
	 hJqCEo1KxJXJ9AWNfzINwvxYi/k5ZkX/dhh9O1JTqJMLYirKSY+yXP+anl5QHxZg7haNo
	 a42l2bHsVuenBl2PDaLOq2CzRKETxmjwLjQhwJklPzDCba7fwib0RHc5g0VWCxECbNjzt
	 HR0BweOBi5naRT9K8oqZ9PXcy94q3sK0DHYIAtoQvln0FDD16qZ1wKVwDP2aTnKcpPCMJ
	 WPU80DoADz5B8ZsMZ8Ll/jC1OQmrVp8HwnlbwGWFgo8JrWgJwHqOB2A3+1sNvsQjIjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMz10HvY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55162606A31D
	for <v9fs@lists.linux.dev>; Mon, 14 Dec 2026 17:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMz10HvY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C151F00936;
	Mon, 14 Dec 2026 17:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269656;
	bh=4o1dE1F+q8o5J3q6uiIQDLhpKAtOwROoWWdFrA4YQ3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BMz10HvYAUE9bSeyLrfgyWdIuPIefDScf+Na5neudyzOtazaYdAwu2oO4njlhpqWx
	 MRJ6Jzvv2Sg5Pgk7FvD60gt9NuaAMmZPwNybtCRGYmkArNiUkm8cpHPVUzTwG6OwUO
	 HA0bC63vLwIkMNIDD+ZXpyKI45S37+41kmBSedwctACUk9T1oKuJlN50WhvFxT3OCk
	 DqZ+B51iNG9GCbXBv/JoXhwdnaFhtsGqTxt2y8ZTUL68Z7IvsL/j+AsqcWVwRc1Ws7
	 1qMjcjGbl+T7bE+b8vT5MA6DB5vWcDdImI0if1KH39/lEABuUVeH8hYMhssiz90cMj
	 owQM9t2ysy9Ng==
Message-ID: <sashiko-outbox-269167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] 9p: fix i_size corruption with cached mounts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Mulqueen" <mike@method-b.uk>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261214171426.1490134-1-mike@method-b.uk>
References: <20261214171426.1490134-1-mike@method-b.uk>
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
Date: Mon, 14 Dec 2026 17:34:16 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("9p: fix data corruption with writeback caching durin..."):
  11 potential issues (1 Critical, 3 High, 5 Medium, 2 Low)
- Patch 3 ("9p: fix NULL deref in v9fs_vfs_getattr_dotl()"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214171426.1490=
134-1-mike@method-b.uk
