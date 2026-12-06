Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591612;
	b=n8gNYDbURNtoEwJmAuGulUIOpMkCColpuGkPH71FZK57MbyveS9XGbbKoXjgIWZBUE7a
	 lu1u5Qb9RXiaCc2RUKUhfKNQDa8Gml5jrcKTcm0BviVlfhzFPslaFChUOpymYM5DEEOX5
	 k3WwRIE1yY4t3w/27PlhqV5J8OkDDlmPD0CIrD3LHlIu5+K+hf4xoKvH2QNvC+J7xtWi0
	 0PO4NWb0sfASL8DYMCJFjqa4pMzXAbwqM3W5v6fcAi443TMHkze6B2OK8e4QzW6SakoI2
	 IjXMgJyx2VMOlhYng/NmvvVTiBzAQFLNd3Uy8Kz190cNVq/WwuXbvSADbAG1MVzqDhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591612;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6rb+ELFFyGkFzdGycIOemmU5+adxW7X9ncrtWTyzddA=;
	b=pWiw6HcOz14oN2KBCgtKBaHej0L/6u8VRowcnXexhisGPIPZasVLCc8IsKbpPJSTGFdg
	 9nSe4UC9qvuqazqU4IVTD1Pv2J+ltYcmCufUmLLzuQ+jHNPvnJB7ZZc7cTxVA20GgNAC2
	 jW3cJW9QoDJECsckYYnUIXUn5XDbi1wa0YPs/Qv/v84ayOfHBWNDCFG4LAeaO0F0cudAI
	 GQco8Tc35PyvAwyFIxufOWrB6ma516gvHImoqjROAo2f0IPztPaoDKKGXi07GUxBl9iZ8
	 76goVJEvx9QdRPD9idVTtUde1JAjMbrRn5h2GR4ie311ITVIK0snNgUYbMbcf7ATAvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+MdeU+u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116FB606A31F
	for <v9fs@lists.linux.dev>; Sun,  6 Dec 2026 21:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+MdeU+u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9379F1F0092B;
	Sun,  6 Dec 2026 21:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591611;
	bh=6rb+ELFFyGkFzdGycIOemmU5+adxW7X9ncrtWTyzddA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P+MdeU+uRcsJdMVvACoqbpL0nkVKQzzRx8cHi8iANY69GEHWP7s1rnGsw6jeZ63d/
	 P7RVcT6IUp+e9i2TzCWmScLazNSza4LEbzfXujKnUuX7EeClF+xaSaWpaC5y6z1ygb
	 iOThfA5182j0tHQ5423Ynntp7i2x7mxNitIyraP8sHYdOHmSZG3Zu7dQ3Kievc/m82
	 iK0pjD3pkCtva+accUIHv+RgUwSpZH2QjsZBXcvAMCOlmSbxGDJrXcOYKP/wKN4R3j
	 2ERDRzNeOL20qZmP7c1XbQd+JEKCn/wNGyEjRw6p4XbW8+2Psl4TCKciSo1IiV5/7r
	 uMdw7DiD3LCNw==
Message-ID: <sashiko-outbox-252862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p: don't increment a server-owned zero nlink
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261206205619.1574677-1-zong.carry@gmail.com>
References: <20261206205619.1574677-1-zong.carry@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 21:13:31 +0000
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] 9p: Fixes trailer cites ac89b2ef9b55 instead of b271ec47bc11
- [Low] 9p: commit message misstates cache check effect on uncached
  mounts
--

commit 3d1bf731e19417fa03c71f26ff6a45d5e620567d
Author: Zong Cao <zong.carry@gmail.com>

> 9p: don't increment a server-owned zero nlink
>
> A 9P2000.u or 9P2000.L server can report nlink=3D0 for an existing
> directory (via the 9P2000.u "HARDLINKCOUNT 0" extension in
> v9fs_stat2inode() or st_nlink=3D0 in v9fs_stat2inode_dotl()), which 9p
> applies verbatim with set_nlink().  A subsequent mkdir or directory
> rename into that directory calls inc_nlink() unconditionally on the
> parent directory inode, tripping
> WARN_ON(!(inode_state_read_once(inode) & I_LINKABLE)) in inc_nlink()
> (which panics systems running with panic_on_warn).
>
> Reproduced against an unpatched v7.4-rc5-gd14d00a5fea1 against a
> 9P2000.u mount after the server reports HARDLINKCOUNT 0 on an existing
> directory d1 followed by mkdir d1/sub:
>
>   WARNING: fs/inode.c:465 at inc_nlink+0x163/0x180, CPU#1: mkdir/363
>   RIP: 0010:inc_nlink+0x163/0x180
>   Call Trace:
>    v9fs_vfs_mkdir+0xb0/0x1a0
>    vfs_mkdir+0x36d/0x8a0
>    filename_mkdirat+0x131/0x4c0
>    __x64_sys_mkdir+0x6b/0x90
>
> Commit 4e915aa85661 ("9p: don't decrement a server-owned zero nlink")
> already addressed the symmetric drop_nlink() side in v9fs_dec_count().
> Add a matching v9fs_inc_count() helper that checks
> (CACHE_META | CACHE_LOOSE) (leaving uncached mounts unchanged, matching
> v9fs_dec_count()) and skips inc_nlink() when inode->i_nlink is already
> zero under inode->i_lock.  Update v9fs_stat2inode() and
> v9fs_stat2inode_dotl() to perform set_nlink() under the same
> inode->i_lock critical section against concurrent
> __v9fs_lookup_revalidate() refreshes, and use v9fs_inc_count() in
> v9fs_vfs_mkdir(), v9fs_vfs_mkdir_dotl(), and v9fs_vfs_rename().

[Severity: Low]
Does "(leaving uncached mounts unchanged, matching v9fs_dec_count())"
accurately describe this change?

Before this patch, v9fs_vfs_mkdir(), v9fs_vfs_mkdir_dotl(), and
v9fs_vfs_rename() called inc_nlink() unconditionally on all mounts.
Skipping inc_nlink() when neither CACHE_META nor CACHE_LOOSE is set
changes uncached mounts to stop updating dir->i_nlink locally.

> Tested against the reproducer on v7.4-rc5-gd14d00a5fea1.
>
> An AI assistant was used to help draft this patch and changelog.
>
> Fixes: ac89b2ef9b55 ("9p: don't maintain dir i_nlink if the exported fs d=
oesn't either")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zong Cao <zong.carry@gmail.com>

[Severity: Low]
Should the Fixes tag cite commit b271ec47bc11 ("fs/9p: Update link count
correctly on different file system operations") instead?

Commit ac89b2ef9b55 ("9p: don't maintain dir i_nlink if the exported fs
doesn't either") only added v9fs_dec_count() for drop_nlink().  The
unconditional inc_nlink() calls in v9fs_vfs_mkdir(),
v9fs_vfs_mkdir_dotl(), and v9fs_vfs_rename() were introduced earlier:

  Fixes: b271ec47bc11 ("fs/9p: Update link count correctly on different fil=
e system operations")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206205619.1574=
677-1-zong.carry@gmail.com?part=3D1
