Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941566;
	b=RGsZ0pK4GKaT7FRRkkyiNT1sKOMI0Wpq+/lzsZwR7gr3dUCyJMT00MMUfojFarF6/18y
	 8apjrN7yylNw0i3f92fBc5FNxKxTX4UU3gJNeTIVw4LC36Qkv1gGggF7bzCQNy0Xd25cT
	 uVGBSRoOGpx2o1osg7HtZk4QbNl6xV75vQwQETUqPS2wsIXdWjgZMkoBxB2VbOw6VWq+g
	 QdSyUZOd3U6Qaa1Kme6EsGhUVrWS9/lap73V42XLOp5d3U7Xz1f4tozy4WQ3jk6+lzjKQ
	 r1uxGfkwOC/S/A/x8jQmO+9GyesMslyKoaSZ9wBoMACgEUPi4eqT2ML0j6ezniDvx4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QZ5PIepwFo9214o47JnVrVr/lZKLtWl6HQerE69v0II=;
	b=czJNi6pd3THP10U8IFpgRsn4J1f+NZjUWDQGWfLYRUwFhgGTv9axDeyy3Y9sjxoD9F/V
	 p+FD2gY3BYoNhmSfgjA13HCsNZkWnEfg9vKkX+V2uFf4g88HwJRL2C4JR963QgKel24vr
	 n9nDaKCPRlgwTRl1BDZab4jFzv3EGsOF3tPiOaFrD8ZceEX3f26zR9g7LlMGoq9eR44ES
	 KZGKCVTi77r1s8qpErKsAwcmC1BG+S+7lVbl6OEZbb5tmIuvZZg59vHgOvV+0tPFt09Fm
	 jKVbJbxuwgRKYHj/YLsKJEIRLe40hn8X5hAINKvcfjbDayhdivoVlnTerPmq92BCnQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdUBC4Ei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9245C606A31A
	for <v9fs@lists.linux.dev>; Tue, 22 Dec 2026 12:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdUBC4Ei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EF231F000D9;
	Tue, 22 Dec 2026 12:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797941566;
	bh=QZ5PIepwFo9214o47JnVrVr/lZKLtWl6HQerE69v0II=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IdUBC4Ei+xz5z1yen7ybhvvsasRzdOBwQOjOPR92iEdefuHkoH25xZX4QWCMQy7iC
	 hxoayWJFkrJPVZ1i6x1isHgzmE9VaVEBC0gYjhbg2qetsX0oH3kH0OyrXwK6E+BNhr
	 etqHbecZl4A/874x4jSsxtEpGunHoqFivxn1EXbEvA44EWH9tERQQlnr/qRnxIOifj
	 8hkcXKnGIT1ptu6jTkb7vGYvvPmbfZpayrsfWMPuN9dMMmvmZOUs7pTWOBfdH1SLhu
	 MIHPY0U9tJ8u9I0mzPqTLIH3zGHhmv/+AmD7IFtmpadexBSbVnvu/FfA/1bw2EK5G0
	 ozSzKGBe48n0A==
Message-ID: <sashiko-outbox-284243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] 9p: serialize setattr size updates against stat and
 writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: v9fs@lists.linux.dev
In-Reply-To: <20261222115510.83592-1-zong.carry@gmail.com>
References: <20261222115510.83592-1-zong.carry@gmail.com>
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
Date: Tue, 22 Dec 2026 12:12:45 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] 9p: async unbuffered/DIO writes bypass size_seq via
  netfs_update_i_size()
- [High] 9p: concurrent mmap writeback during setattr(ATTR_SIZE) desyncs
  file size
- [Medium] 9p: v9fs_stat2inode() clears INVALID_ATTR and clobbers attrs
  on seq mismatch
- [Medium] 9p: PREEMPT_RT seqcount preemption violation in
  v9fs_resize_inode()
- [Medium] 9p: unconditional filemap_write_and_wait() on non-ATTR_SIZE
  setattr calls
- [Medium] 9p: failed setattr(ATTR_SIZE) suppresses writeback size
  updates via size_seq
- [Low] 9p: missing Fixes trailer for commit c60ae98c5aa6 in commit
  message
- [Low] 9p: v9fs_read_size_seq() adds extra inode->i_lock spinlock on
  hot paths
--

commit 14a54c36e0dc4b1cfeb7f498d87e59d614a7e9fc
Author: Zong Cao <zong.carry@gmail.com>

> 9p: serialize setattr size updates against stat and writeback
>
> v9fs_vfs_setattr() and v9fs_vfs_setattr_dotl() hold inode->i_rwsem
> exclusively (via notify_change()) when handling ATTR_SIZE, but call
> truncate_setsize() and netfs_resize_file() without holding inode->i_lock
> and without serializing against concurrent v9fs_stat2inode[_dotl]() or
> v9fs_issue_write() updates.
>
> This causes three problems across all 9p cache modes:
>
> 1. Concurrent v9fs_vfs_getattr[_dotl]() or v9fs_refresh_inode[_dotl]()
>    (e.g. from lookup revalidation on open()) can receive a pre-truncate
>    server size and write it to inode->i_size under inode->i_lock while
>    v9fs_vfs_setattr[_dotl]() is inside truncate_setsize().  If that
>    lands between i_size_write() and pagecache_isize_extended(), the
>    inode size shrinks beneath the extension and hits
>    WARN_ON(to > inode->i_size) at mm/truncate.c:902:
>
>      WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x22e/0x370
>      Call Trace:
>       truncate_setsize+0x8d/0xb0
>       v9fs_vfs_setattr_dotl+0x581/0x970
>       notify_change+0x5ca/0x1340
>       do_truncate+0x1b5/0x210
>       do_ftruncate+0x386/0x680
>
>    A stale stat reply arriving after setattr also regresses i_size and
>    remote_i_size, while an early stat reply observing the new size during
>    the setattr RPC can make the iattr->ia_size !=3D i_size_read(inode)
>    check skip truncate_pagecache(), netfs_resize_file(), and
>    fscache_resize_cookie().
>
> 2. Commit 2c8f4742bb76 ("netfs: Fix potential for tearing in
>    ->remote_i_size and ->zero_point") requires all netfs filesystems to
>    hold inode->i_lock while updating i_size, _remote_i_size, or
>    _zero_point, because all three share inode->i_size_seqcount on 32-bit
>    SMP.  v9fs_stat2inode[_dotl]() and v9fs_issue_write() take
>    inode->i_lock, but truncate_setsize() and netfs_resize_file() in
>    v9fs_vfs_setattr[_dotl]() do not.
>
> 3. v9fs_vfs_setattr[_dotl]() only starts writeback with
>    filemap_fdatawrite() instead of waiting for in-flight writeback to
>    complete, so an asynchronous v9fs_issue_write() completion can race
>    with a shrinking truncate and raise i_size and remote_i_size back
>    past the truncated size.
>
> Add an i_lock-protected odd/even sequence counter (size_seq) to
> struct v9fs_inode.  v9fs_vfs_setattr() and v9fs_vfs_setattr_dotl() wait
> for pending writeback via filemap_write_and_wait(), bump size_seq to odd
> before issuing the size-changing RPC, and on success call a shared
> v9fs_resize_inode() helper that updates i_size, _remote_i_size, and
> _zero_point atomically via netfs_write_sizes() under inode->i_lock,
> runs pagecache_isize_extended(), truncate_pagecache(), and
> fscache_resize_cookie(), and finally bumps size_seq back to even (or
> back to even on RPC failure).  v9fs_vfs_getattr[_dotl](),
> v9fs_refresh_inode[_dotl](), and v9fs_issue_write() snapshot size_seq
> before their RPC and skip updating the size fields if a resize was in
> flight or intervened.
>
> Observed on v7.4-rc7 during concurrent ftruncate(), open()/pread(), and
> mmap() on a 9p2000.L mount.  Compile-tested with KASAN and -Werror, and
> regression-tested over virtio-9p across cache=3Dnone, cache=3Dreadahead,
> cache=3Dmmap, and cache=3Dloose.
>
> Fixes: 059c138bc793 ("fs/9p: Use truncate_setsize instead of vmtruncate")
> Fixes: 2c8f4742bb76 ("netfs: Fix potential for tearing in ->remote_i_size=
 and ->zero_point")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zong Cao <zong.carry@gmail.com>

[Severity: Low]
This patch also fixes the v9fs_issue_write() size race introduced by
commit c60ae98c5aa6 ("9p: Fix v9fs_issue_write() to update i_size and
remote_i_size").  Should that commit also be listed in a Fixes: tag?

  Fixes: c60ae98c5aa6 ("9p: Fix v9fs_issue_write() to update i_size and rem=
ote_i_size")

[ ... ]

> diff --git a/fs/9p/v9fs_vfs.h b/fs/9p/v9fs_vfs.h
> index 5e7b600424988..4d2be6f5db40a 100644
> --- a/fs/9p/v9fs_vfs.h
> +++ b/fs/9p/v9fs_vfs.h

[ ... ]

> @@ -88,6 +89,23 @@ static inline void v9fs_invalidate_inode_attr(struct i=
node *inode)
>  	v9inode->cache_validity |=3D V9FS_INO_INVALID_ATTR;
>  }
> =20
> +static inline u64 v9fs_read_size_seq(struct inode *inode)
> +{
> +	u64 seq;
> +
> +	spin_lock(&inode->i_lock);
> +	seq =3D V9FS_I(inode)->size_seq;
> +	spin_unlock(&inode->i_lock);
> +	return seq;
> +}

[Severity: Low]
Does v9fs_read_size_seq() need to take inode->i_lock?

Calling it before every p9_client_write(), getattr, and lookup
revalidation RPC doubles the inode->i_lock acquisitions on those hot
paths, even when no setattr(ATTR_SIZE) is running.  Since concurrent
writes, stats, and revalidations do not hold i_rwsem exclusively, this
adds spinlock contention on inode->i_lock across CPUs.

Making size_seq an atomic64_t updated under inode->i_lock and read with
atomic64_read_acquire() would avoid the extra lock acquisition while
keeping 64-bit reads tear-free on 32-bit architectures.

> diff --git a/fs/9p/vfs_addr.c b/fs/9p/vfs_addr.c
> index 90756b2c3fdd6..1d706c8575131 100644
> --- a/fs/9p/vfs_addr.c
> +++ b/fs/9p/vfs_addr.c
> @@ -56,6 +56,7 @@ static void v9fs_issue_write(struct netfs_io_subrequest=
 *subreq)
>  	struct p9_fid *fid =3D subreq->rreq->netfs_priv;
>  	struct inode *inode =3D subreq->rreq->inode;
>  	struct netfs_inode *ictx =3D netfs_inode(inode);
> +	u64 size_seq =3D v9fs_read_size_seq(inode);
>  	int err, len;
> =20
>  	len =3D p9_client_write(fid, subreq->start, &subreq->io_iter, &err);
> @@ -64,23 +65,24 @@ static void v9fs_issue_write(struct netfs_io_subreque=
st *subreq)
>  		bool set =3D false;
> =20
>  		spin_lock(&inode->i_lock);
> -
> -		/* We can read the sizes directly as we hold i_lock. */
> -		i_size =3D inode->i_size;
> -		remote =3D ictx->_remote_i_size;
> -		zp =3D ictx->_zero_point;
> -
> -		if (end > i_size) {
> -			i_size =3D end;
> -			set =3D true;
> +		if (!(size_seq & 1) && V9FS_I(inode)->size_seq =3D=3D size_seq) {
> +			/* We can read the sizes directly as we hold i_lock. */
> +			i_size =3D inode->i_size;
> +			remote =3D ictx->_remote_i_size;
> +			zp =3D ictx->_zero_point;
> +
> +			if (end > i_size) {
> +				i_size =3D end;
> +				set =3D true;
> +			}
> +			if (end > remote) {
> +				remote =3D end;
> +				set =3D true;
> +			}
> +
> +			if (set)
> +				netfs_write_sizes(inode, i_size, remote, zp);
>  		}
> -		if (end > remote) {
> -			remote =3D end;
> -			set =3D true;
> -		}
> -
> -		if (set)
> -			netfs_write_sizes(inode, i_size, remote, zp);
>  		spin_unlock(&inode->i_lock);
> =20
>  		__set_bit(NETFS_SREQ_MADE_PROGRESS, &subreq->flags);

[Severity: High]
Can async unbuffered or O_DIRECT writes still raise inode->i_size past a
shrinking truncate by bypassing size_seq?

On cache=3Dnone, cache=3Dreadahead, or O_DIRECT opens, an async write
(e.g. via io_uring) enters netfs_unbuffered_write_iter_locked(), queues
netfs_unbuffered_write_async() on system_dfl_wq, and returns -EIOCBQUEUED
so netfs_unbuffered_write_iter() immediately drops i_rwsem.  In setattr,
filemap_write_and_wait() only drains pagecache writeback and does not
wait for these queued or in-flight async writes.

CPU0 (setattr)                    CPU1 (system_dfl_wq)
v9fs_vfs_setattr_dotl()
  filemap_write_and_wait()
  v9fs_bump_size_seq()  // odd
  p9_client_setattr()
  v9fs_resize_inode()
    netfs_write_sizes(new_size)
    v9fs_bump_size_seq() // even
                                  netfs_unbuffered_write_async()
                                    v9fs_issue_write()
                                      // size_seq mismatch, skips update
                                      netfs_write_subrequest_terminated()
                                    netfs_unbuffered_write_done()
                                      netfs_update_i_size()
                                        i_size_write(end)  <-- > new_size

Because v9fs_req_ops does not set .update_i_size, netfs_update_i_size()
falls back to unconditionally calling i_size_write() under i_lock without
checking size_seq.  This inflates inode->i_size back past the truncated
size and leaves it out of sync with ictx->_remote_i_size.

Draining outstanding unbuffered/DIO writes before the truncate RPC (or
providing a .update_i_size hook that checks size_seq) would close this
window.

> diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
> index 73776416902c2..cc6aa9fcedfd1 100644
> --- a/fs/9p/vfs_inode.c
> +++ b/fs/9p/vfs_inode.c

[ ... ]

> +void v9fs_resize_inode(struct inode *inode, loff_t new_size)
> +{
> +	struct v9fs_inode *v9inode =3D V9FS_I(inode);
> +	struct netfs_inode *ictx =3D &v9inode->netfs;
> +	loff_t old_size;
> +	uoff_t zp;
> +
> +	lockdep_assert_held_write(&inode->i_rwsem);
> +
> +	spin_lock(&inode->i_lock);
> +	old_size =3D inode->i_size;
> +	zp =3D min_t(uoff_t, ictx->_zero_point, (uoff_t)new_size);
> +	netfs_write_sizes(inode, (uoff_t)new_size, (uoff_t)new_size, zp);
> +	spin_unlock(&inode->i_lock);

[Severity: Medium]
Can calling netfs_write_sizes() under spin_lock(&inode->i_lock) violate
seqcount preemption rules on 32-bit SMP with CONFIG_PREEMPT_RT?

On 32-bit SMP, inode->i_size_seqcount is a bare seqcount_t whose
write_seqcount_begin() asserts preemption is disabled.  Unlike
i_size_write() and netfs_resize_file(), netfs_write_sizes() does not
wrap write_seqcount_begin/end with preempt_disable()/preempt_enable(),
and spin_lock() remains preemptible on CONFIG_PREEMPT_RT:

v9fs_resize_inode()
  spin_lock(&inode->i_lock)  // sleeping rt_mutex on PREEMPT_RT
  netfs_write_sizes()
    write_seqcount_begin(&inode->i_size_seqcount)
    <preempted by higher-priority RT task>
      i_size_read()
        read_seqcount_begin(&inode->i_size_seqcount)  <-- spins forever

With lockdep enabled this triggers lockdep_assert_preemption_disabled()
on every setattr(ATTR_SIZE), and a higher-priority RT reader preempting
the writer on the same CPU will livelock.  Adding preempt_disable() and
preempt_enable() around the seqcount update in netfs_write_sizes() would
fix this.

[ ... ]

> @@ -1084,35 +1118,29 @@ static int v9fs_vfs_setattr(const struct mnt_idma=
p *idmap,
> =20
>  	/* Write all dirty data */
>  	if (d_is_reg(dentry)) {
> -		retval =3D filemap_fdatawrite(inode->i_mapping);
> +		retval =3D filemap_write_and_wait(inode->i_mapping);
>  		if (retval)
>  			p9_debug(P9_DEBUG_ERROR,
>  			    "flushing writeback during setattr returned %d\n", retval);
>  	}

[Severity: Medium]
Should the wait in filemap_write_and_wait() be gated on ATTR_SIZE?

Previously, filemap_fdatawrite() returned without waiting when writeback
was already in flight or offloaded to the netfs collector.  Calling
filemap_write_and_wait() unconditionally in v9fs_vfs_setattr() and
v9fs_vfs_setattr_dotl() blocks metadata-only operations (such as chmod,
chown, utimensat, or v9fs_iop_set_acl()) in folio_wait_writeback() while
holding inode->i_rwsem exclusively, stalling concurrent reads, writes,
and page faults on the file.

> +	if (iattr->ia_valid & ATTR_SIZE)
> +		v9fs_bump_size_seq(inode);
> +
>  	retval =3D p9_client_wstat(fid, &wstat);

[Severity: High]
Can a concurrent MAP_SHARED write re-dirty a page beyond the new size
and desynchronize client and server sizes during setattr(ATTR_SIZE)?

v9fs_vm_page_mkwrite() delegates to netfs_page_mkwrite(), which does not
take inode->i_rwsem or mapping->invalidate_lock.  Because mapped PTEs
beyond iattr->ia_size stay writable until truncate_pagecache() runs in
v9fs_resize_inode(), a write fault can re-dirty a page after
filemap_write_and_wait() completes:

CPU0 (setattr)                    CPU1 (mmap + writeback)
v9fs_vfs_setattr()
  filemap_write_and_wait()
  v9fs_bump_size_seq()  // odd
  p9_client_wstat()  // shrinks
                                  v9fs_vm_page_mkwrite()  // re-dirties
                                  ...
                                  v9fs_issue_write()
                                    p9_client_write()  <-- re-extends
                                    // size_seq odd, skips local update
  v9fs_resize_inode()
    netfs_write_sizes(new_size)
    truncate_pagecache(new_size)

The server file is re-extended with pre-truncate data, while the client
sets i_size, _remote_i_size, and _zero_point to new_size and drops the
page.  On cache=3Dloose mounts the sizes stay diverged indefinitely, and a
later extending truncate exposes the stale non-zero bytes on the server
instead of zeroes.  The same window exists in v9fs_vfs_setattr_dotl().

>  	if (use_dentry)
>  		p9_fid_put(fid);
> =20
> -	if (retval < 0)
> +	if (retval < 0) {
> +		if (iattr->ia_valid & ATTR_SIZE)
> +			v9fs_bump_size_seq(inode);
>  		return retval;
> -
> -	if ((iattr->ia_valid & ATTR_SIZE) &&
> -		 iattr->ia_size !=3D i_size_read(inode)) {
> -		truncate_setsize(inode, iattr->ia_size);
> -		netfs_resize_file(netfs_inode(inode), iattr->ia_size, true);
> -
> -#ifdef CONFIG_9P_FSCACHE
> -		if (v9ses->cache & CACHE_FSCACHE) {
> -			struct v9fs_inode *v9inode =3D V9FS_I(inode);
> -
> -			fscache_resize_cookie(v9fs_inode_cookie(v9inode),
> -					      iattr->ia_size, iattr->ia_size < old_size);
> -		}
> -#endif
>  	}

[Severity: Medium]
Can a failed setattr(ATTR_SIZE) suppress a concurrent write's size update
and cause subsequent reads to return zeroes?

When p9_client_wstat() or p9_client_setattr() fails, size_seq is still
bumped twice to a new even value.  If a concurrent write (for example,
retry writeback after an ignored filemap_write_and_wait() error or an
async unbuffered write) extends the file on the server during that
window, v9fs_issue_write() sees the changed size_seq and skips updating
inode->i_size and ictx->_remote_i_size.

Later, when that clean folio is evicted, netfs_release_folio() clamps
ictx->_zero_point to the stale ictx->_remote_i_size, so subsequent
buffered reads in netfs_read_to_pagecache() fill the committed range
with zeroes instead of reading it from the server.  The same applies to
v9fs_vfs_setattr_dotl().

[ ... ]

> @@ -1169,11 +1198,13 @@ v9fs_stat2inode(struct p9_wstat *stat, struct ino=
de *inode,
>  	inode->i_mode =3D mode;
> =20
>  	spin_lock(&inode->i_lock);
> -	netfs_write_remote_i_size(inode, stat->length);
> -	if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
> -		i_size_write(inode, stat->length);
> -	/* not real number of blocks, but 512 byte ones ... */
> -	inode->i_blocks =3D (stat->length + 512 - 1) >> 9;
> +	if (!(size_seq & 1) && v9inode->size_seq =3D=3D size_seq) {
> +		netfs_write_remote_i_size(inode, stat->length);
> +		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
> +			i_size_write(inode, stat->length);
> +		/* not real number of blocks, but 512 byte ones ... */
> +		inode->i_blocks =3D (stat->length + 512 - 1) >> 9;
> +	}
>  	spin_unlock(&inode->i_lock);
>  	v9inode->cache_validity &=3D ~V9FS_INO_INVALID_ATTR;
>  }

[Severity: Medium]
Does clearing V9FS_INO_INVALID_ATTR when size_seq mismatches leave
inode->i_blocks stale on cached mounts?

v9fs_resize_inode() does not update inode->i_blocks, so setattr relies on
v9fs_invalidate_inode_attr() to trigger a refresh.  When a racing stat
reply hits the size_seq mismatch in v9fs_stat2inode() or
v9fs_stat2inode_dotl(), it skips updating inode->i_blocks yet still
clears V9FS_INO_INVALID_ATTR, suppressing future revalidations on
CACHE_META/CACHE_LOOSE mounts and leaving pre-truncate i_blocks cached.

On a mismatch, both functions also overwrite non-size attributes
(timestamps, uid, gid, mode, nlink) with the stale stat reply, and the
unlocked bitwise updates to v9inode->cache_validity race with
v9fs_invalidate_inode_attr().  Note that simply skipping the clear needs
care because __v9fs_lookup_revalidate() treats a still-set
V9FS_INO_INVALID_ATTR after refresh as a file-type change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222115510.8359=
2-1-zong.carry@gmail.com?part=3D1
