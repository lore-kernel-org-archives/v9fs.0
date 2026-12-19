Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687271;
	b=pR/4i/ZlD5MugxAJEmoiI/EMxcMJUGoeiPZ9oz7c1xVkDwONZuvvWqJGLqlCD3ykxluY
	 Kyy88W+0fgHEgwdFTRjkjZDLRlaU206RM0rjZYTeLPkZJ6pc9jeKmGMB14Yu/4cfDVz6T
	 9XPLuM4slNG+apmZfY2ztXGyFyR5Pgrpgoks8LgrXjsaQmvbZYFHzvS+Tkfv6ZgIg4iq4
	 1q/Tg3hSLFKc6PDfkKhmScOeuH7uxJlXSy7k9uBA7+o6600g1IJAiYD9Akq57gaH1gnk9
	 um2PPLJHvQseIuBMWAfDRwxwLSgpfgZooAK6t0TN6TgeU2VxWubZdFShzx7+J5lnTLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F4O4gs6g7lu0LPl7lkZI7IVqXrWb2lMkuSJngiojiEY=;
	b=4NZEh6a46nR3AaFLBmESfQlQsKBbwlptQaxCF5pHbB2RdSlQzm9+pcxyvW4amyeshqpM
	 Z7jVhI/B463PxVmv3owvIF15gnBoweVGYFRccyX81dEhBNlb7kJv3jRPQ0t8UK7YYVD1y
	 rcNfCaokwSdjChrKytuCT5XmNNi4qt92vh1p63YLz0QWR1OkxPjt4qFKQjQUopbJkvdG2
	 +YTlWFgi0k1pzhC/BaIYMP0tuSEKaXPCEv9EMdHLhKcBaDM0X87pgpbbFv6Hrxavmpzq8
	 UJ6DelyJo2xJx8ooUhCGUNc4M7pcWkM6wQDHevXg8cBbd5aWO5v/BrXC81mLCwx/hJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BypCLyn/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E4C606A32F
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 13:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BypCLyn/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72EE41F000D9;
	Sat, 19 Dec 2026 13:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687270;
	bh=F4O4gs6g7lu0LPl7lkZI7IVqXrWb2lMkuSJngiojiEY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BypCLyn/Em12In7zScItYTJY2ixdL+ixIJepD67UjLVFu8IbnUmdNFEcAb1mk2Nxx
	 SLePsPzOts+78SRHYs3z1BKHcQxiY+GBRNUkzDhNT64TMiBoI7z0m5Nbb+R44sQgl2
	 +WI5zCHz3Q67sSioliGzqEMVju74q40ChYmsbCnx3iarf5S/ci22lS4hdiY8wQfrh4
	 9xd2yBHXKPz0xx4otmy5m05T5qYcSoQU/U8QT8Z3b78x/nM10M7aCRC+uPaa3JjaqU
	 jzFNHPrHAm1uBvOht0LMTJ8ohJig1BOkn/twhKad6ip6OfVEC/xKwQhwFyj8Toh4V1
	 DVli2rRPg2Y7Q==
Message-ID: <sashiko-outbox-279485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p: instantiate dentry in v9fs_vfs_link()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiang-Shiu Liou" <shiangshiuliou@gmail.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261219132349.56084-1-shiangshiuliou@gmail.com>
References: <20261219132349.56084-1-shiangshiuliou@gmail.com>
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
Date: Sat, 19 Dec 2026 13:34:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] 9p: missing dentry fid in v9fs_vfs_link() causes open-fid
  fallback
- [Low] 9p: missing Fixes trailer for v9fs_vfs_link() regression commit
--

commit b56f0c5bce9aca3399ddfba31a48393e0df4bc42
Author: Shiang-Shiu Liou <shiangshiuliou@gmail.com>

> 9p: instantiate dentry in v9fs_vfs_link()
>
> v9fs_vfs_link() creates the hard link on the server but never
> instantiates the new dentry, so a successful link returns a
> dentry with a NULL inode.  Callers that inspect the dentry
> immediately, such as overlayfs when it hard-links its shared
> whiteout template in ovl_whiteout(), then hit:
>
>   WARNING: fs/overlayfs/dir.c:218 at ovl_create_real
>
> and the whiteout creation fails with -EIO.
>
> Instantiate the dentry with the old inode on success, matching
> v9fs_vfs_link_dotl().
>
> Reported-by: syzbot+5fd970d204dd5e944326@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D5fd970d204dd5e944326
> Signed-off-by: Shiang-Shiu Liou <shiangshiuliou@gmail.com>

[Severity: Low]
This fixes the missing dentry instantiation introduced when v9fs_create()
stopped instantiating P9_DMLINK dentries.  Should this include:

  Fixes: b6054793069b ("fs/9p: We should not allocate a new inode when crea=
ting hardlines.")

> diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
> index 73776416902c2..78ac75cfdb2d2 100644
> --- a/fs/9p/vfs_inode.c
> +++ b/fs/9p/vfs_inode.c
> @@ -1310,6 +1310,8 @@ v9fs_vfs_link(struct dentry *old_dentry, struct ino=
de *dir,
>  	if (!retval) {
>  		v9fs_refresh_inode(oldfid, d_inode(old_dentry));
>  		v9fs_invalidate_inode_attr(dir);
> +		ihold(d_inode(old_dentry));
> +		d_instantiate(dentry, d_inode(old_dentry));

[Severity: High]
Does instantiating dentry here without attaching an unopened fid cause
later lookups on the new hardlink to pick up old_dentry's open fid?

Because v9fs_create() skips p9_client_walk() and v9fs_fid_add() for
P9_DMLINK, dentry becomes positive with an empty v9fs_dentry->head.  If
the inode is open, v9fs_fid_find() falls back to v9fs_fid_find_inode()
and returns old_dentry's open fid instead of walking from the parent.

On 9P2000.u, v9fs_vfs_rename() on the new hardlink then sends Twstat on
old_dentry's open fid, renaming the wrong link on the server while the
dcache moves the new dentry.  Under access=3Dany, this also lets a user
rename another user's link in a directory they cannot write to.

Similarly, v9fs_remove() or v9fs_file_open() on the new hardlink tries to
clone that open fid via Twalk, failing on compliant servers or removing
old_dentry.

Walking from the parent directory fid to dentry->d_name.name and calling
v9fs_fid_add(dentry, &fid) before d_instantiate() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219132349.5608=
4-1-shiangshiuliou@gmail.com?part=3D1
