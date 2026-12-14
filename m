Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268523;
	b=RXrmm76WUZ1BwMqAkvo+szaEyCvbKsebGWgoPdxe3u8X+lc945V5SWULAsKD7IZSuP39
	 gbZ/nqsk4Yrx2Xe4XMXplXPGiYbklRq5HdqbRPvF4oqbUwUN4ouFVAKzg/OP7C8M1qaU/
	 4t9faypW1qFNpHAcBsSTxpM6xsb5cRx+9rVSNG+XksGngFL6UIEaNw9sXNzBRooEE9zKR
	 +kfRnnK7zOtJGg6ScobWwId0U8c1YXxIIiVzT41OZEzqIeZ6GijPIdQGERdPhZYvQkGmx
	 re04lYvwAGkx917Su6CfWOQ/xCYzoh9DokewT8qqtUnH82k3nBLcJRHzKeB9UoZYoYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ME2dheQNrIWKTLdmZcTmq9vzmFyJDyRNNufs+1Pg/Y=;
	b=UTB9uVOaixM68bhf8IiV+AOcA5asykWE7XpVtnhi6DW/dGBLW/Noa32wJ2RBccXT5zbu
	 gT4RfdOlgOdhm1UGtkT0ZtmBqxxY8mI282lwABDqxvzwbSJyuZOq4/jXxvan/VAGgmaOm
	 6le19YgN1qlejPTxeAtIJyQkSvn+SsKXubdw6puv2BV7Hr1pGwBiNKppqaeD0+0Qf8rvu
	 M+9+lImJMyqSQJ1BYcVhf0ZjYFRvOwUxWrJPvVaY0uSE6FtV+Jw8YPxzEtRpugyfkbruT
	 NheZK/AXA3btfZHaayVNz/UaIozEYWMMA8xutc9kwNL4cfMRgQtDJAvC003ehCR/3zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=DLu4HHOG;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A281606A327
	for <v9fs@lists.linux.dev>; Mon, 14 Dec 2026 17:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A281606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=DLu4HHOG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so2132336f8f.1
        for <v9fs@lists.linux.dev>; Mon, 14 Dec 2026 09:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797268522; x=1797873322; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ME2dheQNrIWKTLdmZcTmq9vzmFyJDyRNNufs+1Pg/Y=;
        b=DLu4HHOGTcTQeDwMhFx41/Bjvl7CvNzJ4zZqh9EN9lXxLp47eEJrIfRXoG9N+ruM3g
         lyY2H73/SvEX+HmpEBHhS0e0B0pp41noyTzmy5xJ9PpqwbnA5TpQNxwaEW9RaZlQF78x
         /lKOtOklwlFOGgTWQr6YX/4vL8MLlU+uWR284=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268522; x=1797873322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ME2dheQNrIWKTLdmZcTmq9vzmFyJDyRNNufs+1Pg/Y=;
        b=caOyrC4fxqqXNmWOlGf/8eGQy8Rm02+HNG0G/1I2/znr0tvW4YMUfGKvflrNUDS0J3
         99Swl0gxy+IwvTjV+Nzd6e80zRC7DPXajOnIg0vR7pp3JT/iqb3LCBJ03EDL61FufopK
         plsc1y97dXEUMwzoLcqXQxsNuhEaDZep+xta8j2I8xFn2TFtNSqvcqItRQaU99lHS5n3
         xdzL7HTGU3uDz4pY8OQX7eP0B8BpAUkmJhu65HqC8nEPm9ERegB9ji5yoG654J1lJHZy
         BOl5ZS/P6u5BY+6dVinJDPet1GPeOYR+ihwWfI1JCU3Jf7G3o0AnzXn5BXNz3qgUZcYE
         IFBg==
X-Forwarded-Encrypted: i=1; AL+hErExWFPxYcgwTFh8zqxRJgyBdjvobhLQR36OkEEbhpPLTz8bonhiEGM335oZtTwiGAGz3Be0@lists.linux.dev
X-Gm-Message-State: APuU4Z84FBmoyvRn7sHWvB5A6Hp8DVrXzlToRIWeXqiRzBy1/MnVtFKA
	59ynbyZ/JNP6V6d74q1RdEBm5eKaHDR5b/fqijMx2yYtxUG9/b97HIRfPXMwwGr5Akk=
X-Gm-Gg: AZFdTZfs7TOGcxAq/l9T9aq9qXnSyQqt9bh35ac9CUP+vThhA4scZbpJ5/PjiIIDAYL
	KROkgx/NuEt800HETeYDCQxs54UX/cdgwo1c/6dlM0xXGhDaPqO5VViIacM0XyjLe2KhpaUnUgJ
	Y9qL4ahH+tuseAAQBU/GCdt3OOJptmj9kXA+i4mh8XUYCbb9G7cM6k0kooa3ES7/oqlsMAhY32E
	LZindrbDwNeqGGtKC98k83QgjnQIYZMlyWTyIbwh4qrCqR2v/xDKWL98vljFsq8MB5SViTkIohi
	/L1CsD+P7aeRMzqBWrJsq3p/r2atIskoVV2YcMgLnc4HM+P15J9yYogl94QSAXkZDwXDtHEdfrL
	yej4qzqnFMstVR2ELofwJJ6twt73usIs7PA+qf7ebSwiTiYBbDfY9gIqxLDe672H/tea/amXSIG
	yTh+5TRtiZ3DPNRRK8AyQxrL29z/qJ6PDi85t34FDz0o0j76Ny8bVInDEBRy/lYVOUUS9kgLkfL
	pm7+tl2jOLwQPmtnMESBR4kKTyDmFCTjAaggneRrLilGRXLaiRH97AcHE8uzTU2fPwcCYCVJM1/
	QQxPQ0sxmBIaODk48+TrJdO9l9JQbH4ymJS5hbQhrdzNpPMiDG3cKnXM8x1T9fhYEUppPa7w9Ce
	8gp+LNXqjMYtPl8Mf5l+a1xtRWIZQedRhgpvREVzs3MxqNeE=
X-Received: by 2002:a05:600c:468a:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bc34d238b9mr142463385e9.13.1797268521724;
        Mon, 14 Dec 2026 09:15:21 -0800 (PST)
Received: from mbl-desktop5.home ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd87fca15csm19546785e9.4.2026.12.14.09.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:15:20 -0800 (PST)
From: Michael Mulqueen <mike@method-b.uk>
To: Dominique Martinet <asmadeus@codewreck.org>,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	David Howells <dhowells@redhat.com>,
	Pierre Barre <pierre@barre.sh>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	v9fs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Michael Mulqueen <mike@method-b.uk>
Subject: [PATCH 1/3] 9p: fix i_size update race in getattr with writeback caching
Date: Mon, 14 Dec 2026 17:14:24 +0000
Message-ID: <20261214171426.1490134-2-mike@method-b.uk>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214171426.1490134-1-mike@method-b.uk>
References: <20261214171426.1490134-1-mike@method-b.uk>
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

From: Pierre Barre <pierre@barre.sh>

With writeback caching (cache=mmap), v9fs_stat2inode() and
v9fs_stat2inode_dotl() unconditionally overwrite i_size from the server
response, even when dirty pages may exist locally. This causes processes
using lseek(SEEK_END) to see incorrect file sizes, leading to data
corruption when extending files while concurrent stat() calls occur.

Fix by passing V9FS_STAT2INODE_KEEP_ISIZE when CACHE_WRITEBACK is
enabled to preserve the client's authoritative i_size.

Fixes: d9bc0d11e33b ("fs/9p: Consolidate file operations and add readahead and writeback")
Cc: stable@vger.kernel.org
Signed-off-by: Pierre Barre <pierre@barre.sh>
Link: https://lore.kernel.org/v9fs/20251227180137.730385-1-pierre@barre.sh/
Tested-by: Michael Mulqueen <mike@method-b.uk>
Signed-off-by: Michael Mulqueen <mike@method-b.uk>
---
 fs/9p/vfs_inode.c      | 7 ++++++-
 fs/9p/vfs_inode_dotl.c | 7 ++++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index 73776416902c..d9207b8c2308 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -1016,7 +1016,12 @@ v9fs_vfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	if (IS_ERR(st))
 		return PTR_ERR(st);
 
-	v9fs_stat2inode(st, d_inode(dentry), dentry->d_sb, 0);
+	/*
+	 * With writeback caching, the client is authoritative for i_size.
+	 * Don't let the server overwrite it with a potentially stale value.
+	 */
+	v9fs_stat2inode(st, d_inode(dentry), dentry->d_sb,
+		(v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);
 	generic_fillattr(&nop_mnt_idmap, request_mask, d_inode(dentry), stat);
 
 	p9stat_free(st);
diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index b224a0893177..2cef6af94df2 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -471,7 +471,12 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
 	if (IS_ERR(st))
 		return PTR_ERR(st);
 
-	v9fs_stat2inode_dotl(st, d_inode(dentry), 0);
+	/*
+	 * With writeback caching, the client is authoritative for i_size.
+	 * Don't let the server overwrite it with a potentially stale value.
+	 */
+	v9fs_stat2inode_dotl(st, d_inode(dentry),
+		(v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);
 	generic_fillattr(&nop_mnt_idmap, request_mask, d_inode(dentry), stat);
 	/* Change block size to what the server returned */
 	stat->blksize = st->st_blksize;
-- 
2.53.0

