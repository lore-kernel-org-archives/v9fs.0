Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485003;
	b=k1yXBeQ8j4yfr/zrfbv3UtQ2HOfk/wUzwgTwU0gwcXeM9Ns5xWLTN3wZN1gwSJRNjy3O
	 ZV+rRlgZKbtX+6+7pG6eZmH961vDVZPjqobBiqAbRlddd4jxddRSfDp2edp441bfDrAnm
	 KuDvzmNUZh7nyVpPQx3LUMbrPS7mERIxyyDItRH0anPz+MAi6k11J1BunnYVMF4iQt50F
	 zGrGFmEqImcuXRayXythQWprOmE1vt1xCnrZmWHAZ7Z/SLTMK2g/RtzVqWnj+OWEMHOSU
	 ASeCfWREaRraqMoNx8PDdaINPUwl8hAeBO30Eple0IDLPW4AbA59y0CFQEnThaQ810Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485003;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ddZisBpnnCcfxMvIJVfy1B0rXUJnrSaLnmyehBmpRwg=;
	b=vd2y4CjWFbpNYehWE72pEVeYy3G8QAjfafzRKTOhCMbaawic/Q1FpIrjpr/g7Kc6003n
	 ewD9ojHCCVtuJ5RZ9vHn28DDHttqjBZvio0T/9WOGHdfcx4ygsO7C7TiximBkVfqqQOiC
	 3TnZPIFG+sTp8YC3MIjDeNzrAzuanM5uCzZ7yhIoB0RTjxEoPbA0FFOcdLleFcpRiMufX
	 HrmkklceJRSySClw2bGxfzNHmgSu7Jk2kiaWpZnpg2M7uaT82rQM6DMTBPMpuuoDp5LRC
	 FIy60jJy8K3MtoctH4T78nUXW5UQl6J8QicC0sXl+MRFhWc/7tE103K7qujat7uGIRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ytj6VKwn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B42606A320
	for <v9fs@lists.linux.dev>; Thu, 17 Dec 2026 05:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ytj6VKwn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B70591F00936;
	Thu, 17 Dec 2026 05:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485002;
	bh=ddZisBpnnCcfxMvIJVfy1B0rXUJnrSaLnmyehBmpRwg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ytj6VKwnlUVwyFskCqJnfkbRPhKghZDFoyhLuCEvp0J8Efq2t0GVwXwIG9YY2wKbz
	 5cXdFDXQl1lFXYigr5X/VO3r7CkJHfZ5oPVtZfsttFk8Y/e2yApsanX2Moco9L2kZS
	 QYoqudefcej7g1f3H82b4wdTEFvdJIABVjD8LBiGm0ptNKv6YMjrEk9YXPPpV2SM7Z
	 Nh60V4tnj8sn0baKfJM3E7d4yrjLamc1MffwH97PXCtWSc9sKW+NE/ayZmwCqtI49P
	 xxSussf0sMBCER2ySPSrFJKJMU/5P9+3XIDXORzqMfBqwLRzSqGSkeLxKop7OmsbFD
	 8THVoFKY3QmCg==
Message-ID: <sashiko-outbox-274502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p: raise the netfs zero point when the file grows on
 the server
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261217051211.288485-1-choam2426@78researchlab.com>
References: <20261217051211.288485-1-choam2426@78researchlab.com>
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
Date: Thu, 17 Dec 2026 05:23:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] 9p: v9fs_set_remote_i_size() unconditionally raises
  zero_point on local growth
- [Medium] 9p: v9fs_stat2inode_dotl() skips remote size update under
  KEEP_ISIZE
--

commit 8e0c237934b2d23d1cdb429eec802906ab09b9d2
Author: Yonghun Shin <choam2426@78researchlab.com>

9p: raise the netfs zero point when the file grows on the server

This commit adds v9fs_set_remote_i_size() to update netfs_inode->_zero_point
alongside _remote_i_size when v9fs_stat2inode() and v9fs_stat2inode_dotl()
process a server-reported file size.

> diff --git a/fs/9p/v9fs_vfs.h b/fs/9p/v9fs_vfs.h
> index 5e7b600424988..e928405a2e057 100644
> --- a/fs/9p/v9fs_vfs.h
> +++ b/fs/9p/v9fs_vfs.h
> @@ -88,6 +88,22 @@ static inline void v9fs_invalidate_inode_attr(struct i=
node *inode)
>  	v9inode->cache_validity |=3D V9FS_INO_INVALID_ATTR;
>  }
> =20
> +/*
> + * Note the file size the server reported.  Must be called with i_lock h=
eld.
> + *
> + * If the file grew on the server, it may now hold data above the netfs =
zero
> + * point, so move the zero point up; otherwise netfslib fills reads of t=
hat
> + * range with zeroes instead of fetching the data.  A new inode gets its=
 zero
> + * point from v9fs_set_netfs_context() instead.
> + */
> +static inline void v9fs_set_remote_i_size(struct inode *inode, uoff_t si=
ze)
> +{
> +	netfs_write_remote_i_size(inode, size);
> +	if (!(inode_state_read_once(inode) & I_NEW) &&
> +	    size > netfs_inode(inode)->_zero_point)
> +		netfs_write_zero_point(inode, size);
> +}
> +
>  int v9fs_open_to_dotl_flags(int flags);
> =20
>  #endif

[Severity: Medium]
Does v9fs_set_remote_i_size() raise _zero_point even when the file only grew
locally, defeating the netfslib zero-point fast path?

When a client truncates a file up, v9fs_vfs_setattr_dotl() advances
_remote_i_size via netfs_resize_file() while keeping _zero_point low, then
marks attributes invalid.  The next lookup or stat() calls
v9fs_set_remote_i_size() with that same size and raises _zero_point anyway.

Uncached hole reads then fall back from local zero-filling to synchronous 9P
Tread requests, and sub-page buffered writes into uncached holes lose the
fpos >=3D netfs_read_zero_point() fast path.  Checking size >
netfs_inode(inode)->_remote_i_size first would restrict this to server grow=
th.

[ ... ]

> diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
> index b224a08931776..ce375a41e3580 100644
> --- a/fs/9p/vfs_inode_dotl.c
> +++ b/fs/9p/vfs_inode_dotl.c

[ ... ]

> @@ -688,7 +688,7 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struc=
t inode *inode,
>  		spin_lock(&inode->i_lock);
>  		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE) &&
>  		    stat->st_result_mask & P9_STATS_SIZE) {
> -			netfs_write_remote_i_size(inode, stat->st_size);
> +			v9fs_set_remote_i_size(inode, stat->st_size);
>  			i_size_write(inode, stat->st_size);
>  		}
>  		if (stat->st_result_mask & P9_STATS_BLOCKS)

[Severity: Medium]
Should v9fs_set_remote_i_size() run outside the V9FS_STAT2INODE_KEEP_ISIZE
check here, as it does in the P9_STATS_BASIC branch and v9fs_stat2inode()?

On cache=3Dloose or cache=3Dfscache mounts, v9fs_refresh_inode_dotl() passes
V9FS_STAT2INODE_KEEP_ISIZE.  If a 9P2000.L server returns P9_STATS_SIZE
without all P9_STATS_BASIC bits, this branch skips v9fs_set_remote_i_size()
and leaves both _remote_i_size and _zero_point stale.

If the file grew on the server, a later partial buffered write past the sta=
le
_zero_point zero-fills the unwritten part of the folio instead of fetching
server data, which can overwrite that data with zeroes on writeback.

Calling v9fs_set_remote_i_size() whenever P9_STATS_SIZE is set and gating
only i_size_write() on V9FS_STAT2INODE_KEEP_ISIZE would match the other
stat paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217051211.2884=
85-1-choam2426@78researchlab.com?part=3D1
