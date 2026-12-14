Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268532;
	b=4oyXcJH+vbbVJgdpZpTmfR39Y2KWRAbTko0dDfq5H4ygneZUEiRTCdOt7bhTn4ucuhc7
	 rI6+WnsNpvHwcxEc943iASv0qyIp37S5TcXrrldO6zVyekRhfUR0cRVfTtgcxGiB5mL7Y
	 cW2H4x43rxd7KF7wgX8ojOm7mLEFzuLTLdp4YJTXQujtbnGF23L1qsLnJFBNzSE+HvQwj
	 SjQHSbfPW+82tHqMwYWSLE6AkIYbPk80M1ML9N1srH+hVSwsfGeUM1Tc5+olo+cbxya3y
	 +Aaz5kBSB6ZcUv4wbzu3J7x5NUL1RC0xENqrGO6ui1aF9gYn4oxKbwaDsQuBXBuUvcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AB04JvA9kK0F2hlCMmIVibRO/AMtlfFL4hmRheOg1qY=;
	b=kbxSlSnYq24sD//UG3IkJoFwxWSsp/CSMU5Bs7E0p+XU4IzoFSE9jdEgDdcClvd/ajDH
	 czkaJMVd3S+oe8F5bfqahAXvuRlXcpxsJ1DML4rgDvuLoSBvbit7HK+GdY2q+3S2qldZ9
	 YOsmFbGyUFDOzkoD4MaM67benVwTP4nkoLdL5wlGjEBQUyJT+OkNOcimIpBlguZDG9TqM
	 u28qRWmilKFEC3mQgRKJVjLZ9f7hnvkB1gwZ56P0RAjPTcb7M+awTsdkI2UmCmpTkrjb+
	 D/5EKgfRG8AnzGJD+CBYSzzV8zaeFtpDOOHQS1PeCH499p86h9UwiWHGAzcMtvSZc6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b="Iws/EZO6";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2039606A33F
	for <v9fs@lists.linux.dev>; Mon, 14 Dec 2026 17:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2039606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=Iws/EZO6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso29318695e9.0
        for <v9fs@lists.linux.dev>; Mon, 14 Dec 2026 09:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797268530; x=1797873330; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AB04JvA9kK0F2hlCMmIVibRO/AMtlfFL4hmRheOg1qY=;
        b=Iws/EZO6fQ1O6krLdwykBIdSJAm8MJJzXygBwx2hPwrn6rQVCBX27+knIYV0DKkUZn
         TpvLq9RfAu7BZAK4KjIRvoo6N6yKWzZHOY+5gRMbSqjMdi/pffg6Ent/HU1ynOww43ek
         /tlDrwkwoPH2EHpAia4KmiJrmyfHoWqPFvkmI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268530; x=1797873330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AB04JvA9kK0F2hlCMmIVibRO/AMtlfFL4hmRheOg1qY=;
        b=fL/Jq3PKCxBM5eWlE23ZEtdJIw5mOejNDQhviW3YV+B5rIvUDAofcrQzecB+usX1R9
         26WDk5JaVb2rPOE6pXgKTS0+rRAXMS7OxFdhTFGikB1iDgOWjgCnAnJlYt01xXiMNvwM
         PI8pw8s9S2to3/ExbneOxrePI626aHe7SvN3IvmGqVYHJKTpzbW04+XskEVtw4l954ca
         XW0yh8/rkCWZ/2DqG9aLliZysJFxJJhibBQn6Gedrdm0UQIHSZDyj05VYvqhtmRt6Lrz
         A0hQQ9ELuiakvQ9z1Ah102omJfp00kwocTCvdxpIErvIvTP7vuKXp9pBeH/heLfh6+bu
         qnzw==
X-Forwarded-Encrypted: i=1; AL+hErFgL4UjT4xo+3CVY+aWYmls5b0yYHQrsOBGYe8xuhIi1N15IK0XWKfv3Od8FFZ+hVvFnSWc@lists.linux.dev
X-Gm-Message-State: APuU4Z9jhKb7rLOEjy5JEX9g/PCTn/u2V9ZLjvEoeVS72tasiq3MDcGS
	cy3agzw24yuN8Fdze5u9K08GuaP5KtgIYEZ/TeGezyNfBuLkj+4ZdM4ARj7I+Rlh26I=
X-Gm-Gg: AZFdTZf9CJ8tr3PDXPDLTM266hFFdvOk/qBbN4nX7+4DPciRD+kENVRaib0hMV0yupK
	ZhzZs6Tm5OT1e4tLe2WZkOjJk4HBQL7psXK57/jo/MY/KMylHoYT2MJ6M1sTwbeRmIp44UdEhaQ
	jRjlkGcLbhTAQ5JrSxArN4qFF3v1NMmKQygfFkAU9XlEsKDeBzQ4BUxcu0I49V5uIBhEMteQ5Z+
	TdyvFIrO5orgTix2PRMG45TSH6UIEbg1lPoGFlXwUT2hXvozpFAkfy2NiqJS2XEAEnh/sWXvg7l
	pLrAogI67B7QyCkV1WlZKfNywrdOybOhJblkQqz469S5Pi05kj0stmZZC0q/NHGvFUC9+EwhTik
	B1zNUZjuKmZzLOJVKGsX58DfNBs+WiJl3M/O+zuJBu5Uy24++qwhRIhNbT4uVlabqsz2ZwqCl+F
	nvwHMLMWsSDk1lNgJexfH+3t6cX+YCsVRIlVCBTymKYALHauwq2oc79CZNlAJplb9G8kwlKvUo2
	Z468jNDCTuxztupveSzPj7YAPcpl/0PnuJLr3dlkXVJy6XJaYI6MPmjlUFT9YedvIjeoxFJz25I
	6eARWWmjK/OF5wF25fOXcghdwYddf67TFZS4sLyhEOImsSCeOCIq1P7WZoOrsI1mITV8ZZuIfCY
	pkoZKsGgqPFBCiBWOVpKnaHZRzMwA2jcyLyR4Le6xpHeqgCo=
X-Received: by 2002:a05:600c:310f:b0:4bb:d968:7cd6 with SMTP id 5b1f17b1804b1-4bc3688d821mr123778575e9.8.1797268529438;
        Mon, 14 Dec 2026 09:15:29 -0800 (PST)
Received: from mbl-desktop5.home ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd87fca15csm19546785e9.4.2026.12.14.09.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:15:28 -0800 (PST)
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
Subject: [PATCH 3/3] 9p: fix NULL deref in v9fs_vfs_getattr_dotl()
Date: Mon, 14 Dec 2026 17:14:26 +0000
Message-ID: <20261214171426.1490134-4-mike@method-b.uk>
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

The previous patch adds two early exits that jump to the fill: label
before st has been set, so the code there dereferences NULL. A stat()
on a cache=loose mount hits it, and so does any
statx(AT_STATX_DONT_SYNC), which umount(8) does on every cache mode.

Only touch st if we actually got one.

Signed-off-by: Michael Mulqueen <mike@method-b.uk>
---
 fs/9p/vfs_inode_dotl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index e7b7053c82f2..69b37148d358 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -492,9 +492,10 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
 fill:
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
 	/* Change block size to what the server returned */
-	stat->blksize = st->st_blksize;
-
-	kfree(st);
+	if (st) {
+		stat->blksize = st->st_blksize;
+		kfree(st);
+	}
 	return 0;
 }
 
-- 
2.53.0

