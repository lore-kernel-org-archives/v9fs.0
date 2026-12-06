Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590584;
	b=JiCf9yHHU9GW0CvAPsok6dJn7q3a7cHZnQTQIiLcsdbrVBpLfq9+Aa5IJJJSaGu0Qeuj
	 adb+Xsof8j3sj3BRcFrRF9PI43/W4bfYzgJ5OpniljNaJxD+14QsPH3bSByR28uBdXhYz
	 VGOMYYW54gOJET8NME+NFY24arnWn0AawViLZwCC3IY34xYetfjovqhGUCKgmpGEQqgD4
	 xmr3xhIeCzljZ9zQgS10wYQ0+J6K21pNIVFFmGlOL9ZUGG3I3VwjbzZtpZgUdKHryTpiq
	 CYBKIIu3UcYCDNzWlkCr4A2hH4cu3LajHAeVPS33CiTPxn6tdkbdi+RoeCQiym+zNyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=asHBFftsmY/TLz3/Ruj91pT2mEQM8a+Eb/YTY962HZ8=;
	b=q2P443on1accMhiBBBKymEpPXZCqY1qIDp7Gn8TrP82tLpb3e4dK86neDfp+B7NroPR3
	 UDArXmmwjbm7tKdNbJRiq6zC9otnbECVJE+bH8tIwEMY0KZRInqJbhi/kOCnEQBaNepok
	 nsgbtRCRMoMkASVqzcS7tb8FBhBw2HSWUKe6w41KvxI2VYNjXXDBnNteINokWDbTSD5w5
	 0dnRZQ+CPf6EwQm/8MYJyl8mR79lhIkJjH8cqgFgP00ke7PClvYUncVTPyrq40JEi+ER2
	 PfOMaRZtpDLLQYLIPk5xeeOo7P+dSV/grIuzCQshyX3oXDkop7iK6b4/FPWQTxUTKCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0+NQT8Z;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A9D606A321
	for <v9fs@lists.linux.dev>; Sun,  6 Dec 2026 20:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A9D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0+NQT8Z
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874cf36e63so4024721eec.0
        for <v9fs@lists.linux.dev>; Sun, 06 Dec 2026 12:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590583; x=1797195383; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=asHBFftsmY/TLz3/Ruj91pT2mEQM8a+Eb/YTY962HZ8=;
        b=A0+NQT8ZcEHrcsmqnzEzyXC/vbuySZ5rR1dC3onr/QCV5f01JjSApnPldr9u7/XUBz
         aku5opRMIUwWQ8XCw4Co4jXXWAUIp7VdV17sElpjlU8Hi8atcmds2nzNES3T1niKv9zd
         rNY09Cl5L/uZt0RuhVMnU9LvYY98TWdDhM/xhR6i9AqA0YcJRpH3hflWyrrwlc4fPzcC
         y2WlDxZyOLgsuHMlZ/Ld6SukAB7ox/5OoEL/udpNbYG5DEoQtnuC5gA8MNOn87kY9bxf
         KuIdfS5yim1M2AaONbtVJESDpwF1F/KHvU3PEry4leBaM3ZdEbT1Jz0x95pQZ1EFZEf/
         s2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590583; x=1797195383;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=asHBFftsmY/TLz3/Ruj91pT2mEQM8a+Eb/YTY962HZ8=;
        b=Lc9UA+sNTCXT6Tae1/IZyGVxYiu3kLdD8CrcWnng8KHq1QY0uxwNxlOij8lpSWPW5s
         TOsxKKOiOW7YvPTxao+q0ja2HeQ7ZVJ7d8dWFGiS/SLqjhgX+k16yaFQ1ELtMbaJKqTO
         xv4ol5Uvg0ZmypJZaeAz+05itDUpgO/AKulH8gR+TPxrTaaxcgF7HEqZ5u3rlmNlWDk2
         osblH4Pjac/GMLWZwRgok/mpB2KfUZlrBkrSEdB0XT6pM0K9DHUkTb94mh6K98ri4mM0
         DNetjMq451+aUdVDAE+SOyXstsaVgq18hLj2+w3IXjNnhOPqmVPj8+wAYzB6hb+dtl+0
         PqGQ==
X-Forwarded-Encrypted: i=1; AL+hErEIZH3vINq+KJejTEG2o4SGjv6ms/StlO20t5IVeZmSUrpBkw+ObfyOlu19YxNrWZ67ok6c@lists.linux.dev
X-Gm-Message-State: AB4q+uEdJUM4s7gFOsPHimX4AvUmSofNV/XLUEQ5+QuF7JMxUePVKmOP
	WpGb7YqJobFad/s5FtUsnhlzH7fajpYbmt0H2e3uwS5VUJTAZTK6JUiP
X-Gm-Gg: AZFdTZfqwrJIoXI3Lh7wMkrCxl/ws5+eoC+s/oiGiANzCRFa9h8NyylDlF7QQrQNrho
	bxzhOYQ3/+McScltepGvMZtGC4qH92X+Kz5UM3NI70pZ32felQMx31jXYp3dAIQvBXdBHVbtY0F
	89Aqzb48O2AUwewfYk7ApmIYVu+W96ZtYbCLjhSSeVIOXeUvBTgEXX8Jf5siGBw/OPPqRVZgT3a
	oRd+/Gmo83gZbalSq3TGrAJpBrgavfYWqm8s931cChqgZT5YKLTA8Xp2yhXcMYQ7yq3LNroXCL9
	p8tirp/xnwA3fCpdUr9sOpMe1QJEo9PwpSVSSXKmrrY/zhp3skoeEr6IqCw7cjAleEeB81QPQbs
	ytoQXjCtU4kzbXvA5lZ70LDZAOIBpJa68fzm5Xv6GsaDCS7nG2NrasqN21R2m6/rOei+CzKIu0L
	mzxedUabNYCcSy2KNyrvsfROK/Sis4dVTt6PjDoZ2TYhH4IKvNfJjWt/XI0kNIKi8LFxYmPNlZc
	zwhXIydC6Wn+Eu/TSCqCXcWIORJZq6D1wKx+TSCMwekm0MBzStCz4KehsQBT7P7NbsVYsmyPP8d
	iG/T0PRSVwg0PiI0LkCNdtdAMyUvPff1E81/HtAPdHMthtR9mI4Cpl0=
X-Received: by 2002:a05:693c:4150:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-38752199c53mr9714261eec.34.1796590582992;
        Sun, 06 Dec 2026 12:56:22 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm52872712eec.10.2026.12.06.12.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:56:22 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	v9fs@lists.linux.dev,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] 9p: don't increment a server-owned zero nlink
Date: Mon,  7 Dec 2026 04:56:19 +0800
Message-ID: <20261206205619.1574677-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

A 9P2000.u or 9P2000.L server can report nlink=0 for an existing
directory (via the 9P2000.u "HARDLINKCOUNT 0" extension in
v9fs_stat2inode() or st_nlink=0 in v9fs_stat2inode_dotl()), which 9p
applies verbatim with set_nlink().  A subsequent mkdir or directory
rename into that directory calls inc_nlink() unconditionally on the
parent directory inode, tripping
WARN_ON(!(inode_state_read_once(inode) & I_LINKABLE)) in inc_nlink()
(which panics systems running with panic_on_warn).

Reproduced against an unpatched v7.4-rc5-gd14d00a5fea1 against a
9P2000.u mount after the server reports HARDLINKCOUNT 0 on an existing
directory d1 followed by mkdir d1/sub:

  WARNING: fs/inode.c:465 at inc_nlink+0x163/0x180, CPU#1: mkdir/363
  RIP: 0010:inc_nlink+0x163/0x180
  Call Trace:
   v9fs_vfs_mkdir+0xb0/0x1a0
   vfs_mkdir+0x36d/0x8a0
   filename_mkdirat+0x131/0x4c0
   __x64_sys_mkdir+0x6b/0x90

Commit 4e915aa85661 ("9p: don't decrement a server-owned zero nlink")
already addressed the symmetric drop_nlink() side in v9fs_dec_count().
Add a matching v9fs_inc_count() helper that checks
(CACHE_META | CACHE_LOOSE) (leaving uncached mounts unchanged, matching
v9fs_dec_count()) and skips inc_nlink() when inode->i_nlink is already
zero under inode->i_lock.  Update v9fs_stat2inode() and
v9fs_stat2inode_dotl() to perform set_nlink() under the same
inode->i_lock critical section against concurrent
__v9fs_lookup_revalidate() refreshes, and use v9fs_inc_count() in
v9fs_vfs_mkdir(), v9fs_vfs_mkdir_dotl(), and v9fs_vfs_rename().

Tested against the reproducer on v7.4-rc5-gd14d00a5fea1.

An AI assistant was used to help draft this patch and changelog.

Fixes: ac89b2ef9b55 ("9p: don't maintain dir i_nlink if the exported fs doesn't either")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/9p/v9fs_vfs.h       |  1 +
 fs/9p/vfs_inode.c      | 35 +++++++++++++++++++++++++++++++----
 fs/9p/vfs_inode_dotl.c |  8 ++++----
 3 files changed, 36 insertions(+), 8 deletions(-)

diff --git a/fs/9p/v9fs_vfs.h b/fs/9p/v9fs_vfs.h
index 5e7b60042498..8d4fe768d50c 100644
--- a/fs/9p/v9fs_vfs.h
+++ b/fs/9p/v9fs_vfs.h
@@ -88,6 +88,7 @@ static inline void v9fs_invalidate_inode_attr(struct inode *inode)
 	v9inode->cache_validity |= V9FS_INO_INVALID_ATTR;
 }
 
+void v9fs_inc_count(struct inode *inode);
 int v9fs_open_to_dotl_flags(int flags);
 
 #endif
diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index 73776416902c..416d645ffe93 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -480,6 +480,29 @@ static int v9fs_at_to_dotl_flags(int flags)
 	return rflags;
 }
 
+/**
+ * v9fs_inc_count - helper function to increment i_nlink.
+ *
+ * Increment @inode's link count only when metadata or loose caching is
+ * enabled and the cached link count is already non-zero.  A server can
+ * report nlink=0 for an existing directory, and incrementing from zero
+ * would trigger WARN_ON(!(inode_state_read_once(inode) & I_LINKABLE))
+ * in inc_nlink().
+ *
+ * @inode: inode whose nlink is being incremented
+ */
+void v9fs_inc_count(struct inode *inode)
+{
+	struct v9fs_session_info *v9ses = v9fs_inode2v9ses(inode);
+
+	if (!(v9ses->cache & (CACHE_META | CACHE_LOOSE)))
+		return;
+	spin_lock(&inode->i_lock);
+	if (inode->i_nlink > 0)
+		inc_nlink(inode);
+	spin_unlock(&inode->i_lock);
+}
+
 /**
  * v9fs_dec_count - helper function to drop i_nlink.
  *
@@ -700,7 +723,7 @@ static struct dentry *v9fs_vfs_mkdir(const struct mnt_idmap *idmap, struct inode
 	fid = v9fs_create(v9ses, dir, dentry, NULL, perm, P9_OREAD);
 	if (IS_ERR(fid))
 		return ERR_CAST(fid);
-	inc_nlink(dir);
+	v9fs_inc_count(dir);
 	v9fs_invalidate_inode_attr(dir);
 	p9_fid_put(fid);
 	return NULL;
@@ -954,7 +977,7 @@ v9fs_vfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		}
 		if (S_ISDIR(old_inode->i_mode)) {
 			if (!new_inode)
-				inc_nlink(new_dir);
+				v9fs_inc_count(new_dir);
 			v9fs_dec_count(old_dir);
 		}
 		v9fs_invalidate_inode_attr(old_inode);
@@ -1136,6 +1159,8 @@ v9fs_stat2inode(struct p9_wstat *stat, struct inode *inode,
 	umode_t mode;
 	struct v9fs_session_info *v9ses = sb->s_fs_info;
 	struct v9fs_inode *v9inode = V9FS_I(inode);
+	unsigned int i_nlink;
+	bool update_nlink = false;
 
 	inode_set_atime(inode, stat->atime, 0);
 	inode_set_mtime(inode, stat->mtime, 0);
@@ -1148,9 +1173,9 @@ v9fs_stat2inode(struct p9_wstat *stat, struct inode *inode,
 		inode->i_uid = stat->n_uid;
 		inode->i_gid = stat->n_gid;
 	}
+
 	if ((S_ISREG(inode->i_mode)) || (S_ISDIR(inode->i_mode))) {
 		if (v9fs_proto_dotu(v9ses)) {
-			unsigned int i_nlink;
 			/*
 			 * Hardlink support got added later to the .u extension.
 			 * So there can be a server out there that doesn't
@@ -1161,7 +1186,7 @@ v9fs_stat2inode(struct p9_wstat *stat, struct inode *inode,
 			/* HARDLINKCOUNT %u */
 			if (sscanf(stat->extension,
 				   " HARDLINKCOUNT %u", &i_nlink) == 1)
-				set_nlink(inode, i_nlink);
+				update_nlink = true;
 		}
 	}
 	mode = p9mode2perm(v9ses, stat);
@@ -1169,6 +1194,8 @@ v9fs_stat2inode(struct p9_wstat *stat, struct inode *inode,
 	inode->i_mode = mode;
 
 	spin_lock(&inode->i_lock);
+	if (update_nlink)
+		set_nlink(inode, i_nlink);
 	netfs_write_remote_i_size(inode, stat->length);
 	if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
 		i_size_write(inode, stat->length);
diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index b224a0893177..39c86d76dc06 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -424,7 +424,7 @@ static struct dentry *v9fs_vfs_mkdir_dotl(const struct mnt_idmap *idmap,
 	v9fs_fid_add(dentry, &fid);
 	d_instantiate(dentry, inode);
 	err = 0;
-	inc_nlink(dir);
+	v9fs_inc_count(dir);
 	v9fs_invalidate_inode_attr(dir);
 error:
 	p9_fid_put(fid);
@@ -649,13 +649,13 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 				stat->st_ctime_nsec);
 		inode->i_uid = stat->st_uid;
 		inode->i_gid = stat->st_gid;
-		set_nlink(inode, stat->st_nlink);
 
 		mode = stat->st_mode & S_IALLUGO;
 		mode |= inode->i_mode & ~S_IALLUGO;
 		inode->i_mode = mode;
 
 		spin_lock(&inode->i_lock);
+		set_nlink(inode, stat->st_nlink);
 		netfs_write_remote_i_size(inode, stat->st_size);
 		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
 			i_size_write(inode, stat->st_size);
@@ -678,14 +678,14 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 			inode->i_uid = stat->st_uid;
 		if (stat->st_result_mask & P9_STATS_GID)
 			inode->i_gid = stat->st_gid;
-		if (stat->st_result_mask & P9_STATS_NLINK)
-			set_nlink(inode, stat->st_nlink);
 		if (stat->st_result_mask & P9_STATS_MODE) {
 			mode = stat->st_mode & S_IALLUGO;
 			mode |= inode->i_mode & ~S_IALLUGO;
 			inode->i_mode = mode;
 		}
 		spin_lock(&inode->i_lock);
+		if (stat->st_result_mask & P9_STATS_NLINK)
+			set_nlink(inode, stat->st_nlink);
 		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE) &&
 		    stat->st_result_mask & P9_STATS_SIZE) {
 			netfs_write_remote_i_size(inode, stat->st_size);

base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.49.0

