Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662378;
	b=BO35kO/8QvrVbr/2vAkfQJuookpzq4/OcxJzireuVrBQB49ISlTzKodQcRhkEvIGxx2c
	 ue7iY15aQ5gKrr46R7MJrM/aGDdrHkLa02iH+5rjm5WAxrM9rUogIcKNfPnIJMD6G/mC3
	 FJO3AiIIl4r+YxSRqCIFIO6+YO1qcFtxATRkblf8j5WNJJKwd+8x0aaeyeLc36DKTnLbT
	 CHTzEDxBHnF/ui2qyn8ZuTfSwnN/CjnCfwMgp20zQeIe0al2bYBAhd0jcRvN0pLgeGXHL
	 HH9PuXOZvGxiydql821LIy36oYzOChQFMyML3P3iJhrmgh6Xesk48XxyLZKI+lO+OfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4oFmfnU8ZtqFMgVbM0Plplqm8KkpGOshLCM+NbhnkCk=;
	b=nFFPL19EYF7w5bNSFredf0HnssYk4/d2Vbs2edZJyR6yyvaD8YubQIGdnSUSUvQil0yK
	 2MPDzRQUAw6/h/tJpQepxodl2NuVDxNENLMZLc14lrFZLFnGzRsuEbv/V7V8nxxvIXyXi
	 Yyd0nVNTwrOeMGBy6myOsmPzWbTvIqHlju2k+gQat5Kni8k1cRcc++plhPT2qblDM5H5G
	 R9JWtqluCKn0XcD96Nny7TIxxycSm7GluxNQDzQDzxF506ILH5ZgFIIAQMfsHSlucY01V
	 LAvjbLF06LFjZJlbykTaZhH+mD+KpP5CmeWFT+J6NqfkeOQ8cx8f3KdYQTOsdW1cCEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=edera.dev;
	spf=pass smtp.mailfrom=edera.dev;
	dkim=pass header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=M+x9Hp6c;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F40606A684
	for <v9fs@lists.linux.dev>; Wed, 30 Dec 2026 20:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F40606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=edera.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=edera.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=M+x9Hp6c
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5624bc0023fso22461481cf.2
        for <v9fs@lists.linux.dev>; Wed, 30 Dec 2026 12:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798662376; x=1799267176; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oFmfnU8ZtqFMgVbM0Plplqm8KkpGOshLCM+NbhnkCk=;
        b=M+x9Hp6cJVwURqszv7mFtN4jQfzTe7yDh87lxwTru8aL67nSzHzlqGzjXWakJggAp1
         QNaORUmkJcm7GT7o8JoW/dBlJdToMofBj9T37elhL74nImYjORRl3QZXX+9qC9NPZVWx
         rIVoSceXc6zeswF9gjp1xFJnkZTTTtZEg4F2fsb/gmRCG4S6rcokGp3ZJJvKh1sp0ygR
         cY0eH9WvMisXhMLkJKK4Rn1RVWlSGqCZHC64o/C01biRBIXKwldHmMqPmtO4FY4yyWbi
         oJZhQO+mtSfYiFS6qUik0shiwnWPcWrBORiwqZUbAaA5YmQxhVgkKX5baRycPi0SYL3Z
         1OyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662376; x=1799267176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oFmfnU8ZtqFMgVbM0Plplqm8KkpGOshLCM+NbhnkCk=;
        b=uj5yRjWY25XW9XjbmgGNSz2AUNaP0tpkSjzdCdfCmMDlRUevXk63K5mT6B2ZZTPL/x
         0qkVyIqrkgFW02sIQmen7NVlBxdaviRP8JzCkkxsLJ+cgb3zsCP353u4Pb33/F5wCDGs
         pWj01qe0aNnIt7dQcWuiTsDNbfuhPuu+aSYwtlTQkBEZyMNze5weqfjP4Ge4JiHCpONr
         tRH/zyQJcpyVTNEbuXM0ajZSFMeM6bETKk3+poEpl3Nh1mv3o0a6KmAMkMMCepFry7mV
         IgcCug689C3Fmdmg8PtKmpEfGiB3kLuL9EX8q18FPb6i15kuCQEKrpXhrZc+nWW04aDS
         nzPw==
X-Forwarded-Encrypted: i=1; AL+hErEYLrPtuYuz6Dx1G+YUEcEQ+NWrObZY4eCfBSCmN6/PODteg0SgC0xzPsE8r0Z0TP8RfmoM@lists.linux.dev
X-Gm-Message-State: AB4q+uHZTw5n/3PiX12s6EDLTy7ly2DvGKnoMUzzM6w5u4xPW2c8ZKsk
	OfuPI0BqtEbKyQYAHUDkjnLJrLX3gHOuVocOSQxxafw5oDC/y8wszCp3i72HCdANVuQ=
X-Gm-Gg: AZFdTZedxNnR5e4npSZdnexBrneiCnBPRxyRztjc1SMcelYetKTSbkE6DPhPlXj5Nec
	e4sUTQc6wJjHyFeNrrcUgyrA5Fg/HTkrkiBNSW1q5R4eNJJPXuh4Y3yQK0UjDyx3KJENWZA7A9W
	qjrO1nvrb3z5YlUMTPFdep60zzT3BzyqaiDanCxnWDrwfV7XO9ChVMfaKjKcMiJU6Uf4pDkO0Is
	PLI2cPUq2bB9dasEmmUIuk7ZahuqE40JfwXkyqkFswcAUv1oRAcmGXDnSITID/AeYT+6Ss/aRUH
	5vM0l/9FUPNbYW3tNSFJRH+YOhSxLZ3WfDhVxzTnbwEfPW/tiCpLNKjAOXu6cEC7owy2+HTdB99
	xL4wGtZ0UEer1zX71RhSfVRFL+LtvYVCD32LkBg5s3Jf24Ab/7OcM6wuS66+/6l2raHyGPobjts
	DMpCCXD/J4XKS2u+WqbSZ2xi7lEG4fN4o/t7bN2HXXf7caRGrqrgCxSI0jE+ymnYZtHrxNmVgoq
	10yjmYCiFUG4eRmODz4NrM2KHYBniDCg/ZIlX7hSfFykmjuJuV6e55lb+pc7A+zP8gwly96nACL
	R5Spy6mRxFMvo98pJK95OpDqkLkeqHU1AJxkh7fM4PrkUMpdAK2+Fss6qFB51OetKzS/gTCmPAD
	tmlmvZB/gmkRB
X-Received: by 2002:a05:622a:13c9:b0:562:54bc:3a71 with SMTP id d75a77b69052e-56254bc3ec7mr45849161cf.44.1798662375660;
        Wed, 30 Dec 2026 12:26:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4244asm290157606d6.41.2026.12.30.12.26.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 12:26:15 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	v9fs@lists.linux.dev,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] 9p/xen: grant each ring page by its own frame
Date: Wed, 30 Dec 2026 15:23:54 -0500
Message-ID: <20261230202354.48797-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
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

xen_9pfs_front_alloc_dataring() looks up the frame of the first data page
and grants the frames that follow it for the other pages. The pages come
from alloc_pages_exact(), so they are contiguous in the guest's physical
address space, but in a PV guest the machine frames behind them can be
anywhere. The backend then maps the wrong frames, or fails to map them.

A PV guest can get into this state by ballooning down and up again. With
xen-9pfsd as the backend, mounting a share then hangs, and the daemon
logs:

  xen-9pfsd: 1.0 specified illegal request length 0

Look up the frame of each page instead. This doesn't change anything for
guests other than PV, where the frames are always contiguous.

This patch and its changelog were prepared and tested with Claude Code.

Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested on f69035c81d74 with a PV domU under Edera's Xen 4.22 tree (in
    QEMU) and xen-9pfsd in dom0. After ballooning the domU from 512 MiB to
    160 MiB and back, the mount hangs without this patch. With it, the mount
    works and a 3 MB file reads back correctly. A domU that was not
    ballooned works with and without the patch. Only compiled on Arm.

 net/9p/trans_xen.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
index 690d94123..4dfb60401 100644
--- a/net/9p/trans_xen.c
+++ b/net/9p/trans_xen.c
@@ -374,7 +374,8 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 	}
 	for (; i < (1 << order); i++) {
 		ret = gnttab_grant_foreign_access(
-				dev->otherend_id, virt_to_gfn(bytes) + i, 0);
+				dev->otherend_id,
+				virt_to_gfn(bytes + i * XEN_PAGE_SIZE), 0);
 		if (ret < 0)
 			goto out;
 		ring->intf->ref[i] = ret;

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)

