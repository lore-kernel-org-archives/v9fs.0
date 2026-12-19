Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690016;
	b=mfc0YoT03a0jXHGZpGxHXPi7i2JJZLjQpm9d9H9oP7f77Ov7M+wj9D1lUwnVi4iSkdhv
	 7BEPHJ+zJEzNlLwXWqxC9fdpak0N+RCk+G85ujGX0T8ib2l18gMvG6ozJHyvQbxt7GhqC
	 0SUmEDPNJntATwbbHq1RscGo5IOkhBQxka/aRSl3216Kcrlp5YJjKKMKs5mRnxy/i2T2E
	 4I17khf94c1pd+3LlVX/E6nvgEu1nTcKOlJ4yfLAnvC+eUCxeRyKXrofBa8i0yCNDBtkC
	 ktBwdMjQUpizo67XpWCmKL/ziSPttMW+KODckRuOMP6x7tCRqf0YM9cQdsphRJluSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0G8FctDJv4aK8/US+Qd6PcJrp226iGVPwCRI6k0DVbY=;
	b=SQ45nfKbhQ2sI2U8JoR2bnjpLnl6Lh/Bm0gW/sTsCgqr5WJKMGLocv2lzWKZbpFVn47Z
	 KBPdzJFs3Kr34I+raky4aPkfJWy0jsnGCsRYJV0oMwOYiBf7pid0z05RtUNpCNGcqjzyJ
	 FOubSIHmeFV8idrMG0cpWGPw4eUWQDPhBWhGfQBCKNdGpIyES9T6TxEduhvD40CygO5U1
	 gcpZcobPXibagJaHsDO7R0CC5Vl6sHd1jaDOmPmkN8LGyuN6250PluVrb+XqtBkQ4VQzP
	 yhMXbxXAFEDDxk7q/wRt6/zoeaPmN6o/6363gDexkKFmAoejBLjMw6lYof6Cvad6RSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Iq/6syFh";
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DDD606A32F
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 14:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DDD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iq/6syFh
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce402b3dc4cso664602a12.0
        for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 06:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690015; x=1798294815; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0G8FctDJv4aK8/US+Qd6PcJrp226iGVPwCRI6k0DVbY=;
        b=Iq/6syFhhLRFyOhN2A1gokos+Wj0UMqhI4B4WU8Hew3fxzKGrkPAgtisjomHFxmRk7
         qVvU/qdZaAT1wFKPTxZY3OIUZpPvCPTyBzIC3yRB6h9NGzljCURX4tISkenfk7NPE0Wb
         CX0w+qNojqwNsjEwwb/4bIXpo1iQnITEnlgzr5k8vItpqcJ8C4EtIAvH8uDFWpUaB7ZD
         drqzrLxEiGEUioOqBFq5vKuE6shpwwaYsgqM8puAfnXSklLWWN35rpVqvLUW84UX/rNo
         3b1rAdHBAk0KjsAJWXKdoyLyx4mCvr9/KZIQIaDPLnpD7cXUl2yEmKTbmP7lZp0liNbx
         /gMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690015; x=1798294815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0G8FctDJv4aK8/US+Qd6PcJrp226iGVPwCRI6k0DVbY=;
        b=oKHqO/QY32qX0G8nyB2uw+N83+LR56wd901YxusqeeMwf8n+SUocEI1CscFR1lL5o2
         6g94JzsSc6UwMOu875tWvUddNNagXK691Mhy6aSxLNOEAXbTqdO5yK0q7mMNLG7eXOE7
         Bv2UC0FS2BaUvNBm36hbP6/IEAMJxu57/T3KNnEk1AUgF0qNHmOA7gN2mR63MXEhbfmD
         DOf1AZZJK2o6IXipqH29VPQk7v//ct0x5271iBn7Of90tjdlrX2eakzUQ6hbu7I2+jQl
         F7YEvtN/uTE4e2gTnPjTJlxLArI8Bb7zLfGc7zPmN6F1h6dlxr4Alp5Lpm58dmmEHKi1
         HjmQ==
X-Forwarded-Encrypted: i=1; AL+hErGWSnKn2sL2Q61+w+cX0jyxbNY+HPG9/0Xb3kC8wocJMd7AADgpjGgMAyyfd2i4cMvPcpRh@lists.linux.dev
X-Gm-Message-State: AB4q+uHiUGBZpRcRwaxyusTQqgqbGWvo58mHH2wizyaR5LUvc9+t5y7G
	ciwOXTkYhVywqOI0ziWm0abjBfzjWKuVSI9NoWm2hA+6BnoUyFpAQH+3
X-Gm-Gg: AZFdTZepK8QT061zgC48Llv2wD6Wu8NPUQ4BKy1pH7eby5usxZUnONMUCRIYn+5nqJR
	A7sYFtZ6hgfaFGjlF9jqwvJ7c8al6RH8Gj1PC8ROkoS8eDYbtHNyLwWd+GHKeBV9NLRvZ4KzgGR
	MXzTPkOk8LIb9fbrqXZH1O24h1C/m9GyC4GvR5uKiOtZF/oIfF8lpF479apCzWTbSgVDA5WBHLx
	I8kTrdYh3vvcxXiYYDVcAS5nWoTV/m9lkuWMax/SFQB1lCapB6ALOlbS47EjBxTsVuey6dt++Fm
	B6LnHyrEKNWjTyA3mDP3eqUuceQEUpW25Q8jpBcJMpgHE3YJO1U7eZIa/TAmEgm83+c2PJ7uLPO
	gpfX17U9YNee2bsQdytU2N5My3RucGsFlGAOuMuB4VMF13TMlo98AYt5JOfh3EukvmThgb0pb//
	uyLvdqWvBfzSfy+VcXhRsGlREfl1X4EJKcWC/tBnK9lUeac8RU9NKN44fKEMe7Obd+mjz/gqNHL
	WMCexiqzTSTkOFBIQKQgGyfZ68XDVCsp2CVAcB5RjGMOWTonuMyVdVpOCMdzYkw4VnRwTFd2RFt
	/yDH2z2XTAmP6HzMa+fg3sPS9cTWrQGoFmUHOT25tvOZMGpfxYH5MszvXimEIxOdEdOT78hZiKd
	sIqE1N4Ui/BV+UjpRmtvjjRDeZSbKeQ==
X-Received: by 2002:a05:6a20:3d0d:b0:426:934e:f32c with SMTP id adf61e73a8af0-42cb778076bmr1792214637.86.1797690015420;
        Sat, 19 Dec 2026 06:20:15 -0800 (PST)
Received: from kernel-dev.. (211-23-66-203.hinet-ip.hinet.net. [211.23.66.203])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d35136esm1653016a12.27.2026.12.19.06.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:20:14 -0800 (PST)
From: Shiang-Shiu Liou <shiangshiuliou@gmail.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org
Cc: linux_oss@crudebyte.com,
	v9fs@lists.linux.dev,
	syzbot+5fd970d204dd5e944326@syzkaller.appspotmail.com,
	Shiang-Shiu Liou <shiangshiuliou@gmail.com>
Subject: [PATCH v2] 9p: instantiate dentry in v9fs_vfs_link()
Date: Sat, 19 Dec 2026 22:19:54 +0800
Message-ID: <20261219141954.58659-1-shiangshiuliou@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219132349.56084-1-shiangshiuliou@gmail.com>
References: <20261219132349.56084-1-shiangshiuliou@gmail.com>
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

v9fs_vfs_link() creates the hard link on the server but never
instantiates the new dentry, so a successful link returns a
dentry with a NULL inode.  Callers that inspect the dentry
immediately, such as overlayfs when it hard-links its shared
whiteout template in ovl_whiteout(), then hit:

  WARNING: fs/overlayfs/dir.c:218 at ovl_create_real

and the whiteout creation fails with -EIO.

Instantiate the dentry with the old inode on success, matching
v9fs_vfs_link_dotl().  Also walk from the parent and attach the
unopened fid to the new dentry in v9fs_create(): without its
own fid, v9fs_fid_find() can fall back to an open fid belonging
to another link of the same inode, so rename, remove or open
on the new link could act on the wrong path.

Fixes: b6054793069b ("fs/9p: We should not allocate a new inode when creating hardlines.")
Reported-by: syzbot+5fd970d204dd5e944326@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5fd970d204dd5e944326
Signed-off-by: Shiang-Shiu Liou <shiangshiuliou@gmail.com>
---
Changes in v2:
- Walk from the parent and attach the unopened fid to the new
  dentry in v9fs_create(), so v9fs_fid_find() cannot fall back
  to an open fid belonging to another link of the same inode.
- Add Fixes tag for b6054793069b.

 fs/9p/vfs_inode.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index 73776416902c..62831ac994cf 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -616,18 +616,15 @@ v9fs_create(struct v9fs_session_info *v9ses, struct inode *dir,
 		goto error;
 	}
 
+	/* now walk from the parent so we can get unopened fid */
+	fid = p9_client_walk(dfid, 1, &name, 1);
+	if (IS_ERR(fid)) {
+		err = PTR_ERR(fid);
+		p9_debug(P9_DEBUG_VFS,
+			   "p9_client_walk failed %d\n", err);
+		goto error;
+	}
 	if (!(perm & P9_DMLINK)) {
-		/* now walk from the parent so we can get unopened fid */
-		fid = p9_client_walk(dfid, 1, &name, 1);
-		if (IS_ERR(fid)) {
-			err = PTR_ERR(fid);
-			p9_debug(P9_DEBUG_VFS,
-				   "p9_client_walk failed %d\n", err);
-			goto error;
-		}
-		/*
-		 * instantiate inode and assign the unopened fid to the dentry
-		 */
 		inode = v9fs_get_new_inode_from_fid(v9ses, fid, dir->i_sb);
 		if (IS_ERR(inode)) {
 			err = PTR_ERR(inode);
@@ -635,9 +632,11 @@ v9fs_create(struct v9fs_session_info *v9ses, struct inode *dir,
 				   "inode creation failed %d\n", err);
 			goto error;
 		}
-		v9fs_fid_add(dentry, &fid);
-		d_instantiate(dentry, inode);
 	}
+	/* assign the unopened fid to the dentry */
+	v9fs_fid_add(dentry, &fid);
+	if (!(perm & P9_DMLINK))
+		d_instantiate(dentry, inode);
 	p9_fid_put(dfid);
 	return ofid;
 error:
@@ -1310,6 +1309,8 @@ v9fs_vfs_link(struct dentry *old_dentry, struct inode *dir,
 	if (!retval) {
 		v9fs_refresh_inode(oldfid, d_inode(old_dentry));
 		v9fs_invalidate_inode_attr(dir);
+		ihold(d_inode(old_dentry));
+		d_instantiate(dentry, d_inode(old_dentry));
 	}
 	p9_fid_put(oldfid);
 	return retval;
-- 
2.43.0

