Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268871;
	b=Gt0Aoixp3Iyq1x8bKFVvT5sZs/JldjyZAV9EnIxZtc5cmOOmtI7/qOuVB3ISdRNSqxip
	 nOo6+Kn99rQ/PR1UmS1lOzdKurW/j6B4RI0ifGuKQ1TxHFdS3mjBZo+2Swk41HWfoA2wB
	 vrn6cHyhYApvKBDgO5q7rUMZB3Ghu1n6axjs992ilHx4lUYv6Mg4aLQabLvy6nuU3Ern8
	 2ZScp2dtTwFHTluUj5VSc8bUIyfA5dfOXEChRl+SN5N2t4XIzhOgYwy5V+4KlYL1u3GQP
	 tTtj/v0rwJI/RMdv5LNfIIGC92euiMfnFIyzoNhWdbztEcXyerlBCZ7mKWsdUsUJvOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yS3xqYfCmQvL1f5KcLUPGO7bAsop4SOEpiX+YrRTyYA=;
	b=UukaoTs1a/nIFUL+5AXRmqyINvEa4iY5LwYN8Si+dtnSfnfQnc0d8U35FxgDuSbBMOhK
	 Yo/yP/F8RCJVkRIzynIJM/0M8qxaG7wvKwfKwGHgxB+YsipcDq/rEj/yKZg6b8Kdv9HU4
	 OoArXjobK7uP7tkHkYxriAfx3c3vSFAwdG7K03yPLEi8Svau7HjnddNQ7P0KO90lSjhY9
	 ClTL1omaVRLBjD1OK97E2zrFtQLd9BHb6JrWzre7UL45I29NH4pbVT2dDMA7Eo9sw11O2
	 u9AwGF762IuuNZ7L6wL+ogITxjgv8+bjs6JPidRAuhnvacrTM1JNLj4wcVIq1AriKbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McaBBMko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12062606A31D
	for <v9fs@lists.linux.dev>; Mon, 14 Dec 2026 17:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McaBBMko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E58B1F00936;
	Mon, 14 Dec 2026 17:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268870;
	bh=yS3xqYfCmQvL1f5KcLUPGO7bAsop4SOEpiX+YrRTyYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=McaBBMkoo3qFjtbnL57Ghl+yVhuv3JYB7y2UGaTa5MJ6dq9THdEOILf7UfQ9thqls
	 F8hH5htddOemRU/4hs7jMObUc2RE4KBEbLDE771mFh+qLmI5nePknx+AjtU2uckbCj
	 V+p3RdY6Tuo/yt976FgdHU2ryghRrbgflMqbKtpcVesTMbA0UhutVoiaX4M7xtM+g0
	 ysm1eV7ypcJJ/zBwatdDiOe2QhcC4c2+AgiS5Oo4yPCMt6pXDfAKNvXfYixLoGzcfr
	 xoy1S9LeNfRd6KrDnJRmGVpkGdHgljGUCX8bcM6OHvzCer0o2bJbNwlBnQq7jjdAne
	 OkMhUWg9674TA==
Message-ID: <sashiko-outbox-269138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] 9p: fix NULL deref in v9fs_vfs_getattr_dotl()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Mulqueen" <mike@method-b.uk>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261214171426.1490134-4-mike@method-b.uk>
References: <20261214171426.1490134-1-mike@method-b.uk>
 <20261214171426.1490134-4-mike@method-b.uk>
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
Date: Mon, 14 Dec 2026 17:21:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] 9p: fold v9fs_vfs_getattr_dotl() NULL deref fix into parent
  commit
--

commit e6728fafee636a95bf72ca119ca0937fd2662677
Author: Michael Mulqueen <mike@method-b.uk>

9p: fix NULL deref in v9fs_vfs_getattr_dotl()

This commit guards the dereference and kfree() of st in
v9fs_vfs_getattr_dotl() with a NULL check so early jumps to the fill
label do not dereference a NULL pointer.

> diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
> index e7b7053c82f27..69b37148d358e 100644
> --- a/fs/9p/vfs_inode_dotl.c
> +++ b/fs/9p/vfs_inode_dotl.c
> @@ -492,9 +492,10 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
>  fill:
>  	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
>  	/* Change block size to what the server returned */
> -	stat->blksize =3D st->st_blksize;
> -
> -	kfree(st);
> +	if (st) {
> +		stat->blksize =3D st->st_blksize;
> +		kfree(st);
> +	}
>  	return 0;
>  }

[Severity: Medium]
Should this guard be folded into commit "9p: fix data corruption with
writeback caching during concurrent stat" instead of being a separate
patch?

As a standalone fixup, the preceding commit is left with a deterministic
NULL pointer dereference in v9fs_vfs_getattr_dotl() on any
statx(AT_STATX_DONT_SYNC) call (such as during umount(8)).  This breaks
git bisect and risks backporting the earlier commit without this fix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214171426.1490=
134-1-mike@method-b.uk?part=3D3
