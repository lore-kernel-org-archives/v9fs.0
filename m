Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484345;
	b=0ePAYOdIBtSzXpua85lBeZHvguCGLlt0QTr80n3UmsanhfbkE0X/EZc1ebApS6xZVswY
	 Zn6hMz4akGO+MQspqADxHNyVB6CJ0iNu6SeFV4BzBwY6cYR0WCiiQlOY3lkNs/bU0SEa+
	 bSbVavyVRhkvSjcsVG+qxt3hquVvpFAHV5Ck33ES5iw07mQ5IUwiJjyUaVuWqKDomotAA
	 2vS04KVZUwDxocfzae2Zaq1CHkBmeC8pgqtbM+nmEDXeTkwiAYaRBilGQniRP8NFSHX7W
	 5DF3dsNlzTut8hvTY1F8/+RStAdJid5DvTaKlg6bMzL8iuZ/kTitjWz+P29yUnFgJUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=i6PxaPJIS4XWZtINh4R8wOBChHuUSTe8Fp0rQHxBmjc=;
	b=h5bKsB5OWIhxc4mi1kY3vC3+IagIGxy5o16NV7ODHMzhZcPu4eioSY94rRJEKFSYUj9o
	 LMKgUzyZruZ+Mk1ozSYSP9Zsfh+mpryrMbV6CpoMQ0s98971KirfIfBp57AxswV2K6H85
	 xtbGObC4cHDkdr1T4ewHBGb4KJY4+jwJnBxLAyj1ZPJHtr4BhJsTCPZxPNlc47kj4Rylr
	 RFPGjrI7r+S8+NSwk+XBl/PcrxJY0BEYpI4LXDmzIduWBPNtQWtR47Euw5Y2C8C2gCKE/
	 RBGfpu3QU4nyqTEo6CPk5u98xk5rr5hS+x6JOUQnbNVYE7mZoIbwh94IQIF9hV6cxQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B1krMKJX;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6F3606A31D
	for <v9fs@lists.linux.dev>; Thu, 17 Dec 2026 05:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B1krMKJX
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so152003a12.0
        for <v9fs@lists.linux.dev>; Wed, 16 Dec 2026 21:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797484344; x=1798089144; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i6PxaPJIS4XWZtINh4R8wOBChHuUSTe8Fp0rQHxBmjc=;
        b=B1krMKJXlXD7ESWsWcTu8OVKyToII5HVqjOXp/BjH4/If6wbnn0rrV0UOro+37U61f
         ZQEiWjsR0Ky3ugixAQUHpU+FmhyjZMl6RozfeeoXtscr1ylSv/THsj39jIPulpbRSVQc
         wqyjoeY6KxQI5MgikhjzRFRWiKZOl8276H3G/Yht4hbjn6Ei3ScqXpMM5c/x5cHh8yZD
         AY8DDf08CNzfYXIbewRC9IQBY7Bldn9gZcWV5uzOdXS7Zmn/QQkkZU23srj1fTrldPHC
         xYip8NNSxSrun1WL4upvBAi7vvYJjymlmBSPDqybzzwJdC3lDLoEvhruwdVjKgLCs8b1
         rVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484344; x=1798089144;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i6PxaPJIS4XWZtINh4R8wOBChHuUSTe8Fp0rQHxBmjc=;
        b=TDD4kCDf9azHSFJ9XZrzSe540jx6xiz7GohAzsLKMHCpISkoROVjzeY72eaOi6jxDE
         nsxWKK/ts87j2oOCQ9sDk6Sk1EtEEMKyLo85V2SbPm4M5edIujtONsmSV5+5R7Jc2OAV
         dy0en8rOH82oZJxD6dy5IvYCnTy9KB2xDtp/XSBwOQi2xUbu5r/3VWRsMZp1qT9FCmQw
         UySVlnz6WcHBiphWf2Dz+dtftPbS201kOU2Qy1i84PvXG5zbB/JtuaGtpBRQ+MkzpuuN
         nZfADpPaLtZHBoeo6m40OoLIJvq92ecv2sno7qz66QhFbvDnb+Z01R2DyFaBY/dAoS19
         gW4g==
X-Gm-Message-State: AB4q+uHwn7wan1MF6qC7eimw0wiN/URWFVdZpH1erR+lBgalJTSKLsn0
	+tYra8pKvaLe7EENWWsYIaqO3P8TURufQAl96YgvANWefYLeX5Uosm4z5tIL5URweuE=
X-Gm-Gg: AZFdTZcH0/fiPvtjPxXC7JRi1N6t5hl21Fo/0RnV8GdixnkoJPcJXtQNm+snNsTbqhV
	MWPCEybAFCiBS5w/1HzGiiW0ivgqvrSlbboS08MTUwwERhhoGAlX6xV5ExTBz+cKPY8PrxHsmZf
	52SWMXyM2+9GsfDpSexuR0zFfFQ+UPSinWhztsbeJGWuityZ0q/waNyTED82dtS0zA8B4YKlIQd
	Bj4ayzZnOVb6fpexF4lBn8KxQgyrXoin/7+4ibI9ohlTDbztgw7f9UXR+bZBuhGpFskBBNDJE7U
	JFigiomoqlrFWaYqBTilJl0vn6Y3cpsYtyxpdCB8d0DlA0mdz6n+F1mKrc/jwDUorOaroMS0aFB
	XDNloyy7kLKkmZ5RP98CzbY7CYAeaRO8bGJc1+zGKK+sEdRuTvZHXHpl06+/suBUVLVy6gaQO/U
	QSebMkaYCXmTOJ9n5SzhpGIYkmv03DixdFkiJEoCsrKvV06hyvyuT6aG28BK6rddWOI2CPy+BAG
	Z3RNrr1DeOryQ1rH9lTE7iN08mx9KMG7ykVfnO6P4X4BNGdaGCsGD8cvYRdOsMVLT886sz1xZdR
	k+L2NBAqkXDhE0i6d/nkjMZ0lIo7Q4OsB9vJ0JQpxf7Cn/gsiUkfWEXKSvCS3ETevLhb48NOIWk
	XhJchtM7SX/hlDZzGwUlbig==
X-Received: by 2002:a05:6a20:7f9c:b0:3f9:9114:8045 with SMTP id adf61e73a8af0-429e97a8da5mr901781637.43.1797484344329;
        Wed, 16 Dec 2026 21:12:24 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm4358631a12.10.2026.12.16.21.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:12:23 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: asmadeus@codewreck.org,
	ericvh@kernel.org,
	lucho@ionkov.net,
	linux_oss@crudebyte.com
Cc: v9fs@lists.linux.dev,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH] 9p: raise the netfs zero point when the file grows on the server
Date: Thu, 17 Dec 2026 14:12:10 +0900
Message-ID: <20261217051211.288485-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With cache=readahead or cache=mmap, a file that grows on the server
while a client holds it open reads back as zeroes on that client in the
new range, and a read-modify-write of the file then replaces the data on
the server with those zeroes.

netfslib does not read from the server at or above the inode's zero
point and fills such ranges with zeroes locally instead. The zero point
is set from the file size when the inode is set up, and after that it is
only moved by local writes, truncation and folio release.
v9fs_stat2inode() and v9fs_stat2inode_dotl() update i_size and
remote_i_size when the server reports a new size, but leave the zero
point at the old size. A read of the range the server added is then
filled with zeroes without sending a Tread, and the zeroed folio stays
in the page cache as uptodate.

For example, with a 4096-byte file held open on a cache=mmap mount and
4096 bytes appended to it on the server, fstat() on the open fd reports
8192 bytes, but pread() of [4096, 8192) returns zeroes. Writing the
whole file back stores those zeroes on the server.

Move the zero point up to the size the server reports whenever that is
above it, as AFS does when it sees a third-party change. New inodes are
skipped, as v9fs_set_netfs_context() sets their zero point right after
the first stat. Data that is already in the page cache is still not
revalidated; in particular, if the old size was not folio-aligned, the
zeroes cached past the old EOF in the last folio are still returned.

Tested on current mainline (7.4-rc7+) with KASAN and a QEMU 10.0
virtio-9p share, growing the file from the host while the guest held it
open (old sizes 4096 and 65536). Without this patch the new range read
as zeroes and the server copy was overwritten in 9 out of 9 cache=mmap
runs and 8 out of 8 cache=readahead runs. With it, all 10 cache=mmap
and 10 cache=readahead runs read the server data and the server copy
was kept. cache=none was unaffected, and basic read/write/truncate/mmap
checks gave the same results with and without this patch.

The issue was found with an AI-assisted code review, and the analysis,
fix and testing were done with an AI coding assistant.

Fixes: 100ccd18bb41 ("netfs: Optimise away reads above the point at which there can be no data")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
 fs/9p/v9fs_vfs.h       | 16 ++++++++++++++++
 fs/9p/vfs_inode.c      |  2 +-
 fs/9p/vfs_inode_dotl.c |  4 ++--
 3 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/fs/9p/v9fs_vfs.h b/fs/9p/v9fs_vfs.h
index 5e7b60042..e928405a2 100644
--- a/fs/9p/v9fs_vfs.h
+++ b/fs/9p/v9fs_vfs.h
@@ -88,6 +88,22 @@ static inline void v9fs_invalidate_inode_attr(struct inode *inode)
 	v9inode->cache_validity |= V9FS_INO_INVALID_ATTR;
 }
 
+/*
+ * Note the file size the server reported.  Must be called with i_lock held.
+ *
+ * If the file grew on the server, it may now hold data above the netfs zero
+ * point, so move the zero point up; otherwise netfslib fills reads of that
+ * range with zeroes instead of fetching the data.  A new inode gets its zero
+ * point from v9fs_set_netfs_context() instead.
+ */
+static inline void v9fs_set_remote_i_size(struct inode *inode, uoff_t size)
+{
+	netfs_write_remote_i_size(inode, size);
+	if (!(inode_state_read_once(inode) & I_NEW) &&
+	    size > netfs_inode(inode)->_zero_point)
+		netfs_write_zero_point(inode, size);
+}
+
 int v9fs_open_to_dotl_flags(int flags);
 
 #endif
diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index 737764169..6b90862ba 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -1169,7 +1169,7 @@ v9fs_stat2inode(struct p9_wstat *stat, struct inode *inode,
 	inode->i_mode = mode;
 
 	spin_lock(&inode->i_lock);
-	netfs_write_remote_i_size(inode, stat->length);
+	v9fs_set_remote_i_size(inode, stat->length);
 	if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
 		i_size_write(inode, stat->length);
 	/* not real number of blocks, but 512 byte ones ... */
diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index b224a0893..ce375a41e 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -656,7 +656,7 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 		inode->i_mode = mode;
 
 		spin_lock(&inode->i_lock);
-		netfs_write_remote_i_size(inode, stat->st_size);
+		v9fs_set_remote_i_size(inode, stat->st_size);
 		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
 			i_size_write(inode, stat->st_size);
 		inode->i_blocks = stat->st_blocks;
@@ -688,7 +688,7 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 		spin_lock(&inode->i_lock);
 		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE) &&
 		    stat->st_result_mask & P9_STATS_SIZE) {
-			netfs_write_remote_i_size(inode, stat->st_size);
+			v9fs_set_remote_i_size(inode, stat->st_size);
 			i_size_write(inode, stat->st_size);
 		}
 		if (stat->st_result_mask & P9_STATS_BLOCKS)
-- 
2.47.3

