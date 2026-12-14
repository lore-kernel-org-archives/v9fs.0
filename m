Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269656;
	b=BCLmX5B+87Puyk1vC019A9MWajWqVky4yZMxFezcvgWCFUcuRrVHFop+LidPEV2EUoA3
	 cMtPbA+uiksd+mp1kh5fHGwUB2aYH2vAL3r63dRJiM3OZ+gaJyTdZYRd0OWmmKl17lNrL
	 slei6KddYqWDABxNEdkYHOZOF1jCtkSKeGYbCsTo+vmN4QF9uFD/X5iFT+fEYQdHQTd3K
	 7Yge+7hbWqgMtmdLeVGB6gKcESbjlNCKav8Ki7IuPWRBaWhjyblsUcOS0Wj/XPi6Nx6EJ
	 dHmD6JqmcmRYifTOghG6XWGg3xjrAI/AG89uqIqb3lSFVdiXXcH7SLefmHQyNkuPoqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269656;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o5LC7oHjAzHTkIlDblY9BzDiiLlgvFTn2z/jwAyTmFw=;
	b=qWsaXW0Ts54cF/ExevUYxl0YcuCola+3Gc7hA4lIltVCqMXqRJDExcNpZaXkq9sL7YFF
	 QmVMg6ief3M3OGsCSo48x4RctOtsufcVZTn7aeo3XBu8OYjXUUO4RB9O0VmbFrRHkmwIL
	 GAQ1MIunVet2w+DegLJMB89MkMpqnAjaoN/nxWR+TN2unAjUt8KrU/U3Rc1RGRfRoauJX
	 mnfz+FzBun31IcM4jCbZBnpI41QtsUJW0GsAz+IuP5KbphL2Xbwr1FgXXAa+EAODOhjjI
	 DLGTtlJJfH25wddTdHdMFOaHPxmxyaWeqamajR7e7Md061Me6cAzBbDpCdPI7+yrYBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6NomOjv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85618606A327
	for <v9fs@lists.linux.dev>; Mon, 14 Dec 2026 17:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6NomOjv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45A201F01565;
	Mon, 14 Dec 2026 17:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269656;
	bh=o5LC7oHjAzHTkIlDblY9BzDiiLlgvFTn2z/jwAyTmFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m6NomOjvFw5gcrfZAglKb3uZHXAqP3fggcQIolfz0/MJPGVUtsfsldR0vwMeaze9A
	 OUDCXTnjlUa3zjmYaERl/dTDf8rXiFTG5v2tEHQkutiCkmA4OedoFjsgEGLZT+yUvG
	 JhFxNri3a0ckQ0MHgoxEPnCUrMsZfR91HOEN52+rkWmb+LWCef7Zudd7FgcSSuCbIj
	 tXxMq498BzZDarMZh4a7RHHumyG1V2kSpMaI+tan3c1tuflBO1dhII/8rGq42Qu1hX
	 Ll5GTy1zNxiw999nvSvJDx8yOO4G78mMNZ0F99jpp30Klp+m2QK3fe4yoTi19ZDCTT
	 NNu3+AtUUDXrg==
Message-ID: <sashiko-outbox-269166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] 9p: fix data corruption with writeback caching
 during concurrent stat
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Mulqueen" <mike@method-b.uk>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261214171426.1490134-3-mike@method-b.uk>
References: <20261214171426.1490134-1-mike@method-b.uk>
 <20261214171426.1490134-3-mike@method-b.uk>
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
Date: Mon, 14 Dec 2026 17:34:15 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Critical] 9p: concurrent writeback and stat race regresses i_size in
  v9fs_stat2inode()
- [High] 9p: filemap_invalidate_inode() fails to discard dirty folios in
  stat2inode
- [High] 9p: V9FS_INO_MTIME_UNCERTAIN unset on buffered/mmap writes
  skips sync in stat
- [High] 9p: NULL dereference of st in v9fs_vfs_getattr_dotl() breaks
  bisect
- [Medium] 9p: race on V9FS_INO_MTIME_UNCERTAIN loses write mtime in
  stat2inode/setattr
- [Medium] 9p: v9fs_stat2inode() skips i_blocks update when remote size
  matches
- [Medium] 9p: v9fs_stat2inode() ignores V9FS_STAT2INODE_KEEP_ISIZE flag
- [Medium] 9p: missing fscache cookie invalidation on server size change
- [Medium] 9p: spurious full-file pagecache invalidation and TLB
  shootdowns in stat2inode
- [Low] 9p: missing Fixes tag for d9bc0d11e33b
- [Low] 9p: v9fs_stat2inode_dotl() clears mtime uncertainty without
  mtime
--

commit d1eafbaa371be8498d68ffbd33449621bbfddb95
Author: David Howells <dhowells@redhat.com>

> 9p: fix data corruption with writeback caching during concurrent stat
>
> When using writeback caching (cache=3Dmmap), v9fs_vfs_getattr/setattr have
> two issues that can cause data corruption:
>
> 1. filemap_fdatawrite() initiates writeback but doesn't wait for
>    completion.  The subsequent server stat sees stale file size.
>
> 2. v9fs_stat2inode()/v9fs_stat2inode_dotl() unconditionally overwrite
>    i_size from the server response, even when dirty pages exist locally.
>    This causes processes using lseek(SEEK_END) to see incorrect file size=
s.
>
> Fix by the following means:
>
>  (1) Make cache_validity a bitmask and use atomic bitops on it.
>
>  (2) Use a flag to keep track of when the mtime is 'uncertain'.  Set this
>      upon completion of a write subrequest and clear it when we either
>      fetch and update the mtime or do a setattr.
>
>  (3) Alter getattr to make the following choices, in order of preference:
>
>      (a) If in CACHE_META/LOOSE mode, don't care about keeping mtime/i_si=
ze
>          uptodate.
>
>      (b) If AT_STATX_FORCE_SYNC is supplied, then sync all outstanding
>          writes and wait, then fetch the new stats.
>
>      (c) If AT_STATX_DONT_SYNC is supplied, then the user specifically sa=
id
>          they don't care and we do as LOOSE.
>
>      (d) If the mtime is marked uncertain and STATX_MTIME is specifically
>          requested, then do as FORCE_SYNC (stat(2) will do this).
>
>      (e) If in CACHE_WRITEBACK mode, start the writeback, but disregard t=
he
>          mtime change on the server for now.  Note there's nothing to
>          guarantee the ordering writeback will write to the server versus
>          the stat retrieval, so mtime may or may not be seen to be update=
d.
>
>      (f) Otherwise, writeback is not initiated.
>
>  (4) Make setattr write and wait and clear the uncertain mtime flag.
>
>  (5) Update ->netfs.remote_i_size after a successful Write RPC call that
>      appears to move the EOF marker.  Writes are done synchronously, so we
>      only have to worry about one at a time and netfslib uses a lock to
>      serialise writebacks.
>
>  (6) Fix the updating of i_size in stat2inode by:
>
>      (a) Just set it for a new inode.
>
>      (b) If the retrieved file length matches ->netfs.remote_i_size then
>          skip updating i_size.  Assume nothing has changed on the server
>          and the local i_size is correct.
>
>      (c) If they don't match, then assume a third party interfered and
>          invalidate the local cache and discard any local changes, then
>          update i_size and remote_i_size.  The invalidation has no effect
>          if we're doing unbuffered I/O.
>
> Signed-off-by: David Howells <dhowells@redhat.com>
> cc: Pierre Barre <pierre@barre.sh>
> Link: https://lore.kernel.org/v9fs/1667424.1771432276@warthog.procyon.org=
.uk/
> [mike@method-b.uk: rebased onto v7.4-rc6; dropped step 5, already
>  upstream as c60ae98c5aa6; moved review remarks out of the changelog]
> Signed-off-by: Michael Mulqueen <mike@method-b.uk>

[Severity: Low]
This fixes the writeback caching bug introduced when filemap_fdatawrite()
was added to getattr and setattr.  Should it carry:

  Fixes: d9bc0d11e33b ("fs/9p: Consolidate file operations and add readahea=
d and writeback")

[ ... ]

> diff --git a/fs/9p/vfs_addr.c b/fs/9p/vfs_addr.c
> index 90756b2c3fdd6..dd7bf736da382 100644
> --- a/fs/9p/vfs_addr.c
> +++ b/fs/9p/vfs_addr.c
> @@ -81,6 +81,7 @@ static void v9fs_issue_write(struct netfs_io_subrequest=
 *subreq)
> =20
>  		if (set)
>  			netfs_write_sizes(inode, i_size, remote, zp);
> +		set_bit(V9FS_INO_MTIME_UNCERTAIN, &V9FS_I(inode)->cache_validity);
>  		spin_unlock(&inode->i_lock);

[Severity: High]
Does setting V9FS_INO_MTIME_UNCERTAIN only in v9fs_issue_write() miss
buffered writes and writable mmap faults that have not finished a write
RPC yet?

Under cache=3Dmmap, netfs_perform_write() and netfs_page_mkwrite() dirty
folios without invoking v9fs_issue_write(), and v9fs_req_ops does not
implement .post_modify.  When stat(2) runs while dirty folios are pending
or the first writeback RPC is still in flight, V9FS_INO_MTIME_UNCERTAIN is
still clear, so v9fs_vfs_getattr() and v9fs_vfs_getattr_dotl() fall back
to filemap_fdatawrite().

Because netfs_writepages() returns immediately under WB_SYNC_NONE when
writeback is already active, getattr does not wait for the write to hit
the server and overwrites local mtime with a stale pre-write timestamp.

[ ... ]

> diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
> index d9207b8c2308b..f33f07bce2180 100644
> --- a/fs/9p/vfs_inode.c
> +++ b/fs/9p/vfs_inode.c

[ ... ]

> @@ -1020,12 +1030,16 @@ v9fs_vfs_getattr(const struct mnt_idmap *idmap, c=
onst struct path *path,
>  	 * With writeback caching, the client is authoritative for i_size.
>  	 * Don't let the server overwrite it with a potentially stale value.
>  	 */
> -	v9fs_stat2inode(st, d_inode(dentry), dentry->d_sb,
> -		(v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);
> -	generic_fillattr(&nop_mnt_idmap, request_mask, d_inode(dentry), stat);
> +	v9fs_stat2inode(st, inode, dentry->d_sb,
> +			(v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);

[Severity: Medium]
Should v9fs_stat2inode() and v9fs_stat2inode_dotl() still honor
V9FS_STAT2INODE_KEEP_ISIZE, or should the flag and its callers be updated?

This patch stops checking V9FS_STAT2INODE_KEEP_ISIZE in both stat2inode
helpers even though v9fs_vfs_getattr[_dotl]() and v9fs_refresh_inode[_dotl]=
()
still pass it for CACHE_WRITEBACK and CACHE_LOOSE.  In CACHE_LOOSE mode,
v9fs_refresh_inode[_dotl]() (from link(2) or dentry revalidation) does not
flush writeback before querying the server, so ignoring the flag lets a
refresh invalidate cached pages and overwrite i_size backwards.

[ ... ]

> @@ -1145,6 +1162,7 @@ v9fs_stat2inode(struct p9_wstat *stat, struct inode=
 *inode,
>  	inode_set_atime(inode, stat->atime, 0);
>  	inode_set_mtime(inode, stat->mtime, 0);
>  	inode_set_ctime(inode, stat->mtime, 0);
> +	clear_bit(V9FS_INO_MTIME_UNCERTAIN, &v9inode->cache_validity);

[Severity: Medium]
Can clearing V9FS_INO_MTIME_UNCERTAIN after the stat RPC returns lose a
concurrent write's mtime update?

CPU0                                CPU1
v9fs_vfs_getattr()
  p9_client_stat() -> mtime T1
                                    v9fs_issue_write()
                                      p9_client_write() -> server mtime T2
                                      set_bit(V9FS_INO_MTIME_UNCERTAIN)
  v9fs_stat2inode()
    inode_set_mtime(..., T1)
    clear_bit(V9FS_INO_MTIME_UNCERTAIN)  <-- stale T1, flag lost

Because nothing serializes the stat RPC and clear_bit() against
v9fs_issue_write(), subsequent stat(2) calls see the flag cleared and skip
force_sync, continuing to observe stale mtime.  v9fs_stat2inode_dotl() and
v9fs_vfs_setattr[_dotl]() (which does not block concurrent mmap writeback)
have the same race.

[ ... ]

> @@ -1173,14 +1191,26 @@ v9fs_stat2inode(struct p9_wstat *stat, struct ino=
de *inode,
>  	mode |=3D inode->i_mode & ~S_IALLUGO;
>  	inode->i_mode =3D mode;
> =20
> -	spin_lock(&inode->i_lock);
> -	netfs_write_remote_i_size(inode, stat->length);
> -	if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
> +	bool set_size;
> +	if (flags & V9FS_STAT2INODE_NEW_INODE) {
> +		set_size =3D true;
> +	} else if (stat->length =3D=3D netfs_read_remote_i_size(inode)) {
> +		set_size =3D false;
> +	} else {
> +		/* Uh oh - the server copy appears to have changed. */
> +		filemap_invalidate_inode(inode, false, 0, LLONG_MAX);
> +		set_size =3D true;
> +	}

[Severity: High]
Does filemap_invalidate_inode(inode, false, 0, LLONG_MAX) actually discard
dirty folios as step (6)(c) of the commit message expects?

With flush set to false, filemap_invalidate_inode() calls
invalidate_inode_pages2_range() and ignores its return value.  Because 9p
has no .launder_folio callback and netfs_release_folio() returns false on
dirty folios, folio_unmap_invalidate() returns -EBUSY and leaves dirty
folios pinned in inode->i_mapping while clean folios are evicted.

v9fs_stat2inode() and v9fs_stat2inode_dotl() then overwrite i_size without
truncating the pagecache, leaving stale dirty folios resident (including
beyond a shrunk i_size) to be served to readers or written back later over
the server's modified file.

> +	if (set_size) {
> +		spin_lock(&inode->i_lock);
> +		netfs_write_remote_i_size(inode, stat->length);
>  		i_size_write(inode, stat->length);

[Severity: Critical]
Can a concurrent stat and writeback race here and regress both i_size and
_remote_i_size back to a stale size?

CPU0                                CPU1
v9fs_vfs_getattr()
  filemap_fdatawrite()  /* no wait */
  p9_client_stat() -> size S0
                                    v9fs_issue_write()
                                      p9_client_write() -> size S1 > S0
                                      spin_lock(&inode->i_lock)
                                      netfs_write_sizes(..., S1, S1, ...)
                                      spin_unlock(&inode->i_lock)
  v9fs_stat2inode()
    S0 !=3D netfs_read_remote_i_size() (S1)
    filemap_invalidate_inode(...)
    spin_lock(&inode->i_lock)
    netfs_write_remote_i_size(..., S0)  <-- regresses remote_i_size
    i_size_write(..., S0)               <-- regresses i_size

The reverse interleaving also fails: if p9_client_write() extends the
server to S1 < local i_size S2 before updating _remote_i_size, a concurrent
stat sees S1 !=3D S0, invalidates the cache, and shrinks i_size from S2 down
to S1, hiding buffered writes in [S1, S2).  Additionally, because
netfs_read_remote_i_size() is checked unlocked before sleeping in
filemap_invalidate_inode(), any concurrent write or setattr during that
window is blindly overwritten once inode->i_lock is taken.

This causes silent data corruption and stale lseek(SEEK_END) results on
cache=3Dmmap and cache=3Dloose mounts, and an unprivileged user who can only
statx(STATX_SIZE) another user's file can trigger it on a multi-user mount.
v9fs_stat2inode_dotl() has the same race in both branches.

> -	/* not real number of blocks, but 512 byte ones ... */
> -	inode->i_blocks =3D (stat->length + 512 - 1) >> 9;
> -	spin_unlock(&inode->i_lock);
> -	v9inode->cache_validity &=3D ~V9FS_INO_INVALID_ATTR;
> +		/* not real number of blocks, but 512 byte ones ... */
> +		inode->i_blocks =3D (stat->length + 512 - 1) >> 9;
> +		spin_unlock(&inode->i_lock);
> +	}

[Severity: Medium]
Does moving the inode->i_blocks update inside if (set_size) leave st_blocks
permanently stale after local truncates or small writes?

Both v9fs_vfs_setattr() (via netfs_resize_file()) and v9fs_issue_write()
(via netfs_write_sizes()) update _remote_i_size without updating
inode->i_blocks.  On the next v9fs_stat2inode() call, stat->length matches
netfs_read_remote_i_size(inode), so set_size is false and inode->i_blocks
is never refreshed, unlike v9fs_stat2inode_dotl() which updates i_blocks
unconditionally outside if (set_size).

[ ... ]

> diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
> index 2cef6af94df22..e7b7053c82f27 100644
> --- a/fs/9p/vfs_inode_dotl.c
> +++ b/fs/9p/vfs_inode_dotl.c

[ ... ]

> @@ -439,25 +439,36 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
>  		      u32 request_mask, unsigned int flags)
>  {
>  	struct dentry *dentry =3D path->dentry;
> -	struct v9fs_session_info *v9ses;
> -	struct p9_fid *fid;
>  	struct inode *inode =3D d_inode(dentry);
> -	struct p9_stat_dotl *st;
> +	struct v9fs_session_info *v9ses =3D v9fs_dentry2v9ses(dentry);
> +	struct v9fs_inode *v9inode =3D V9FS_I(inode);
> +	struct p9_fid *fid;
> +	struct p9_stat_dotl *st =3D NULL;
> +	bool force_sync =3D flags & AT_STATX_FORCE_SYNC;
> +	int retval;
> =20
>  	p9_debug(P9_DEBUG_VFS, "dentry: %p\n", dentry);
> -	v9ses =3D v9fs_dentry2v9ses(dentry);
> -	if (v9ses->cache & (CACHE_META|CACHE_LOOSE)) {
> -		generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
> -		return 0;
> -	} else if (v9ses->cache) {
> -		if (S_ISREG(inode->i_mode)) {
> -			int retval =3D filemap_fdatawrite(inode->i_mapping);
> =20
> -			if (retval)
> -				p9_debug(P9_DEBUG_ERROR,
> -				    "flushing writeback during getattr returned %d\n", retval);
> -		}
> +	if (v9ses->cache & (CACHE_META|CACHE_LOOSE))
> +		goto fill;
> +	if ((flags & AT_STATX_DONT_SYNC) && !force_sync)
> +		goto fill;

[ ... ]

> @@ -475,9 +486,11 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
>  	 * With writeback caching, the client is authoritative for i_size.
>  	 * Don't let the server overwrite it with a potentially stale value.
>  	 */
> -	v9fs_stat2inode_dotl(st, d_inode(dentry),
> -		(v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);
> -	generic_fillattr(&nop_mnt_idmap, request_mask, d_inode(dentry), stat);
> +	v9fs_stat2inode_dotl(st, inode,
> +			     (v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : =
0);
> +
> +fill:
> +	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
>  	/* Change block size to what the server returned */
>  	stat->blksize =3D st->st_blksize;

[Severity: High]
Does jumping to fill when CACHE_META/CACHE_LOOSE or AT_STATX_DONT_SYNC is
set cause a NULL pointer dereference on st->st_blksize?

Any statx(AT_STATX_DONT_SYNC) on a 9P2000.L mount or stat(2) under
cache=3Dloose crashes here with st =3D=3D NULL.  This is fixed in the later
commit "9p: fix NULL deref in v9fs_vfs_getattr_dotl()", which should be
squashed into this patch so git bisect is not broken.

[ ... ]

> @@ -660,10 +677,21 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, str=
uct inode *inode,
>  		mode |=3D inode->i_mode & ~S_IALLUGO;
>  		inode->i_mode =3D mode;
> =20
> +		bool set_size;
> +		if (flags & V9FS_STAT2INODE_NEW_INODE) {
> +			set_size =3D true;
> +		} else if (stat->st_size =3D=3D netfs_read_remote_i_size(inode)) {
> +			set_size =3D false;
> +		} else {
> +			/* Uh oh - the server copy appears to have changed. */
> +			filemap_invalidate_inode(inode, false, 0, LLONG_MAX);
> +			set_size =3D true;
> +		}

[Severity: Medium]
Should this also invalidate the fscache cookie when the server size
changes?

On CONFIG_9P_FSCACHE mounts with CACHE_FSCACHE enabled, neither
v9fs_stat2inode_dotl() nor v9fs_stat2inode() calls fscache_invalidate() on
v9fs_inode_cookie(v9inode).  After filemap_invalidate_inode() evicts the
pagecache, subsequent buffered reads repopulate stale data from fscache
and leave the cookie size out of sync with i_size.

[ ... ]

> @@ -675,6 +703,7 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struc=
t inode *inode,
>  			inode_set_mtime(inode, stat->st_mtime_sec,
>  					stat->st_mtime_nsec);
>  		}
> +		clear_bit(V9FS_INO_MTIME_UNCERTAIN, &v9inode->cache_validity);

[Severity: Low]
Should this clear_bit() be inside the if (stat->st_result_mask &
P9_STATS_MTIME) block?  As written, a partial server response without
P9_STATS_MTIME clears V9FS_INO_MTIME_UNCERTAIN without updating mtime,
causing later getattr calls to skip syncing mtime.

[ ... ]

> @@ -690,12 +719,25 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, str=
uct inode *inode,
>  			mode |=3D inode->i_mode & ~S_IALLUGO;
>  			inode->i_mode =3D mode;
>  		}
> -		spin_lock(&inode->i_lock);
> -		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE) &&
> -		    stat->st_result_mask & P9_STATS_SIZE) {
> -			netfs_write_remote_i_size(inode, stat->st_size);
> -			i_size_write(inode, stat->st_size);
> +		if (stat->st_result_mask & P9_STATS_SIZE) {
> +			bool set_size;
> +			if (flags & V9FS_STAT2INODE_NEW_INODE) {
> +				set_size =3D true;
> +			} else if (stat->st_size =3D=3D netfs_read_remote_i_size(inode)) {
> +				set_size =3D false;
> +			} else {
> +				/* Uh oh - the server copy appears to have changed. */
> +				filemap_invalidate_inode(inode, false, 0, LLONG_MAX);
> +				set_size =3D true;
> +			}

[Severity: Medium]
Can triggering filemap_invalidate_inode(inode, false, 0, LLONG_MAX) on any
size mismatch cause spurious full-file cache invalidations and TLB
shootdown storms?

Because v9fs_issue_write() updates the server size in p9_client_write()
before updating _remote_i_size, any concurrent stat or lookup revalidation
misclassifies local appends as third-party interference.  On large mmap'd
or cached files, each mismatch takes mapping->invalidate_lock exclusively,
tears down all mapped PTEs across processes with cross-CPU TLB shootdowns,
and evicts the entire clean working set (both here and in v9fs_stat2inode()=
).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214171426.1490=
134-1-mike@method-b.uk?part=3D2
