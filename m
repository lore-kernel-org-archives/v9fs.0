Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686666;
	b=D/LknsYlJSx5LTRn5+SNFaTfWlRU684NqSnUxEs6PEn8+szxApAoTXOYWL6MqPprdceL
	 W8HmJ1JWt4e7+46pNgP+e7V0NAR28kkJRFHz60uOSrWGIktX9n6o85naliLGf5R1YZyQD
	 uSXyvFrkMtKulRzBYnZEdCp77ZNHB40/5+jju5UBt0nIty/W9G3sL8hWRIU03ysjI+GAf
	 eYsotERdh+c3LUHjIXmGEz78yQLc06F+spSNT48ofSz364qMjmjwvEWvrziyzVpJPpjGd
	 buP7oyplfm6Md6k3Ggo1M6wsZP1upyQsQQolSOkP52i4jKpJygEasQMP/Iw/TgPvxDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DkLYH7kp8PM1rv8mMFRGWgXgerSm8kd63CzvexQbLxY=;
	b=Leg6EWUtkLh8rmccicA/IybpoyCKTr9FEf6DKGODLGWDnUcDMHJt4qHWlcKbxzvVYKM7
	 pv26SQxzC+xhq0EVUup7bK9pSywctnvHqITG0p8jO+O+ONv5fFX8jRKTPByxIboxACRAN
	 XjkZDU92Pxt7aSff1EFQzQZ5OsTFrWkRC8E4+xo0o7gPQtkvbcLuI94N92rYFHGwNrcxq
	 d93MkNQB9ge7JrnczN8TM6H2T8XUjZZFuRiuBn5YtYGK90uIn4LAY6DIvyKF6EzTyD/Xj
	 tNVgfb6bFUxQKG8yKCQGDHGW1hKVJ+y+6CWUoKTDFMmpWfC5llDT1ElBwDgIXI/AgtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BuX/gHYo";
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242C3606A332
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 13:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 242C3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuX/gHYo
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f547c20a19so22329875ad.0
        for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 05:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686665; x=1798291465; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DkLYH7kp8PM1rv8mMFRGWgXgerSm8kd63CzvexQbLxY=;
        b=BuX/gHYormh5Z3Xf+jz/eXk1HUGDKH+STO1LXikl1v8fu1NA+C/+F4wgB/nlOLJ20J
         /4dkNzVSpO8qR2e6+ZSrD8wKGe7XjrOgbnXz0a3NbvRu4TQJIPakwvizET552nBMyAtM
         nVencHRbqbnVWd9ZBdC1+PmILk+GIV7MkOl39ha1cfYXJAaDHDMz1DOQpwGdBOixp6uE
         pGXZm4UjQ69JcC0WWfVY3qRZTa35wkPgYW+qg67A4rJ0WTPYHjuAsZG88cKSpHCEJlQc
         HhpVykzVKEl/mqhUSIAKuriqVyzNEGmZbUM+5e6jZYlv31UwyfkYJLRbr6KT1+HcLCKC
         momQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686665; x=1798291465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkLYH7kp8PM1rv8mMFRGWgXgerSm8kd63CzvexQbLxY=;
        b=SapcXce/P6RKTeiyZYsllLBHZE+CjzbknEjfWzGgdFWlgzmKLURjlwmAkm8LMfCC3/
         SgpW7qlqvJj2/Tkg6tsUb8TcNcUGdINd+LVWb6gOdJazR77DHuPo9DdqgzdtzV8pQ1ur
         ktrNH38MTh1Mh0xFALsdj3YZ5BiJGmotULtPmp1tSsyPgRwe5jWvl4lri7eeBCnkJF4h
         ryu6Vmv63naqm/ho4C8z6P6qkMwBLzL1rb7lZjQUaOiXBA9QfqVWlBe9avnJpyXrN8FM
         YvIh72hq+gZ6aPKkCd80B8uCI3csLkOtKvyBEXfJF+Sg3aNDh+4c8jg9VWrx/6HFE8Y7
         KVEQ==
X-Forwarded-Encrypted: i=1; AL+hErFeRf0QlYmYszGLS7+NnmgDXZ71+jNJA7LQ5AQyc0SpzAUPUTFzxZxed97FQ4rkWpe+fvEM@lists.linux.dev
X-Gm-Message-State: AB4q+uEdjf/xSPKPSAjs3LXzQvxZlf7/Ynv+/t0hGUlInUYeBcWC1WqE
	NtTewcaVd8ewkxMt4oB8KjZPPn9AO56ZHcDr88+KSlKnDB5vQ4iFqKx6
X-Gm-Gg: AZFdTZeK0lyAGPsMV5bGPfk16KstPD0D4V7QiZtWEj3wx7qb/7Vx5B2O22pfzIA8Mjc
	iS2pu9PAQzxBLB/aCDuSsyfbQyHa4i1EDQ4QqswYI0PxRWSV/3CJqyTlMkaaG0y+tumwnTt3t/a
	JAsmMl+TlDKjhylkRii/m/AKh1TaOE0+/UCIVGssNTqx3SIvK/rA2TsW1u1Nbz/0pPLnypfa9z9
	/xieIIENb+3QoZQ7XSDGFKYo87vAoMUuH14G3Yi4Ut/CEBnb0Y2bVDv+7sLf08YB+8PRIiEpir+
	pfP0Z1lqeuBapaxK6xbJf6yH9KyEmS39/YmSBgizx7V/1skBOqZuAPIqt4LgfSGUK281tX0Yfb4
	lsCx0kIDhJCTn5fjDddJlSD76qUOsBwXqXbpMFGLtYDyO1stnYRwVsYImOkzLH/NoAGH93ZxDh5
	3zTvrpAvB1vh95HI5Ss1Aodc6y74abUTcpO5Tiw+b3OWi+aOV3Er2pTQfVBCor9hjpErBVZMQ27
	g4yZWt3/vEg8YTeAnZt/FxtS3sGkz6PRjaKDKvuAPt6wlM2SvF0h6SDDh7a9//oiiCAfEBczJLM
	hGrjmDY3jgXLYiO5H448xyeInOBAur8VSqbRvDDHMr//6EFLBpUkEzXE8o2aO0AedMM+kado+D6
	8JKC+hUzU41/FAJlUs3KDIj4nTJVoYQ==
X-Received: by 2002:a05:6a21:8b0c:b0:41b:6817:2878 with SMTP id adf61e73a8af0-42cd149ce9dmr1568525637.12.1797686665381;
        Sat, 19 Dec 2026 05:24:25 -0800 (PST)
Received: from kernel-dev.. (211-23-66-203.hinet-ip.hinet.net. [211.23.66.203])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d090324sm1540255a12.4.2026.12.19.05.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:24:24 -0800 (PST)
From: Shiang-Shiu Liou <shiangshiuliou@gmail.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org
Cc: linux_oss@crudebyte.com,
	v9fs@lists.linux.dev,
	syzbot+5fd970d204dd5e944326@syzkaller.appspotmail.com,
	Shiang-Shiu Liou <shiangshiuliou@gmail.com>
Subject: [PATCH] 9p: instantiate dentry in v9fs_vfs_link()
Date: Sat, 19 Dec 2026 21:23:49 +0800
Message-ID: <20261219132349.56084-1-shiangshiuliou@gmail.com>
X-Mailer: git-send-email 2.43.0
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
v9fs_vfs_link_dotl().

Reported-by: syzbot+5fd970d204dd5e944326@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5fd970d204dd5e944326
Signed-off-by: Shiang-Shiu Liou <shiangshiuliou@gmail.com>
---
 fs/9p/vfs_inode.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index 73776416902c..78ac75cfdb2d 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -1310,6 +1310,8 @@ v9fs_vfs_link(struct dentry *old_dentry, struct inode *dir,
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

