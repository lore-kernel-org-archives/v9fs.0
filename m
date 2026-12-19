Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698392;
	b=omKMofyYHssWXgvJIfnf50ROt8zcmexXZ6s5+Rth5lKKIXQ1gEkIS2GedWKiBxQ3s5je
	 oMtKWbpTlRKXOzFHeQqJ+BGiG0FXFnyzWUuXJjK2lwTOmAIPCFUtorjXE+vTIGyjlPg7b
	 5k8QnyHMfp7Ju9Soq+jgz/tFjiCyxxABgsme9D7IIIWE7emPQ/ECWibq92DGLYorx9sAs
	 8F2BHT04BZ0LdAF/g+6IRECrAySoiD/9t2uSQvIOGzInfIo0zAA87IQ6PbCH0nK10oKEc
	 /1J7lDnPWXiDyvpXQJAlF25o0FxYR0/W5uVQMQZirDcgaccWA5T0E8EJ+BvmkFxYTxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e79HPmrOlJggb0RQwdtVyubNebfEg94dDNOSzBdgxK4=;
	b=B9VyZp4GoZ2He2QcZZLKNCRNjEvxWm/3Q5zNo12u7Ama2dDNgfV0eK01Q4OqSZK8A1G/
	 17cjbhG02Y3c3cn3gZHX3Yzs7LhwVfgJ03rEIYdjnOgr9xsttjKiVYV0KK8xaEo/VJ17O
	 Dn8K7qoRWs+M9j8eYfYRZFAta3uVNhzAGR/aqS6AGyeOMvBc9KM2o3UtPOhdotGH02DQF
	 ygVtterjmvgb6n6AS7slMMoxbLytqUQWNArzrJqTlcMLOGUn0Eq3VI8JgQVuJ4ObwVERx
	 USRe+JhzbSz0tyHC4eoyiAG6lwYKlUcSdmKaiaOdBs8lbzp+onkcs+UNfhYYEKoiBnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFP0J7Sh;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06721606A32F
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 16:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06721606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFP0J7Sh
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f03f3631b2so16005245ad.2
        for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 08:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698391; x=1798303191; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e79HPmrOlJggb0RQwdtVyubNebfEg94dDNOSzBdgxK4=;
        b=jFP0J7ShgTpJo7MKR4pbQ+Nzvx6T0NPG/BHAZFtw1KBzRVZca/lb2Z6xYbkpAqwxon
         Ic0X/YA8di4zz1D2e/M5xvcemtpsoCAQeHJ6wJmbEYZobH9dw/TKUYnQGCgdLS5sufNd
         FjTdeNllOVXYv/aR7KhHz0gKf4smpManhemaxy0z7X+q47IY+6TYGSwn9d3z3N67k5nS
         gVjLxtOu5gT68za/tFfIPJXXNurXwwBYdWSc4VsT7VpmIdazqoT9JKeQvYMFbC1zqtRN
         RZvRNyEi18kZjB/IE/WYFjI36zaes3kkhNszsxtJwO0doycC47AG7eW7mhjBWYt1l7WY
         +ajQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698391; x=1798303191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e79HPmrOlJggb0RQwdtVyubNebfEg94dDNOSzBdgxK4=;
        b=LzUZIA2ICyDP9piD5LdsgcBaw6mj2Lufx8aGuq2UwE7a8BkJQQTqqL9Zgm0d3ru6wO
         fDxQVbeXr5vZPI3e4cVQ+jUljibMaIjTPP5mJDts/4UkDVafBQBwIh5Tt0Z704FxnOGw
         MZZhgjh/Y8Z7GVf0/x7HsxPz865SVtwQwr3+RBArc+YGlVkfEfXM6VCPWehVkdDnhWya
         qm9DOPAaN1lwkMiBuUW5FlXuyo6mYrNRtdmXvCcNkPZnU0ChRhp9M/xCe+Fn1nSsmWvO
         3guHlPD81ZCQT4jt0GOaEGGNfFZ0ZzykzpxGvRoffKlqO7Hn5+YnlCUX8keSbdF+9pVE
         PlUA==
X-Forwarded-Encrypted: i=1; AL+hErFoAiGc18d4jcupoWqrg+vzX0nDK6iU2jxkOzYbDRqNpjUXqHqDvuJIffKKlqenEps/XThM@lists.linux.dev
X-Gm-Message-State: AB4q+uGONQLtSNC2EOvAm9Jo00Js64ZwuTb5LmSJcpGDLxrFRIaEG62b
	AKAu5NUcNqx/aG/R2pFHrW47hfWnaAQ6B15NyUKYFqR4dtXLs43tg1rY
X-Gm-Gg: AZFdTZeEiNBJFbBuW/PbMDwa5W0GEgIgQwTvFhWjR0y2lOzG8xe0hAve5JDduk/lN+H
	nrks/HwBL05SPJ/elvhdjTKsBpcpv0vtUYC41hINY8b/aNseX2iysbiEFNyjienWe0dOhTHfo/7
	R1jm7LJ4wIKjXaN7J1IvwYkOWVr7tojVfyZKke43ElmJUH9C+Edn7yL1c1LitSZ0Nw88tYTS3U4
	D5dcFRdZwyJIVC8j7pTjx6guVUQE6P3my+r8ycER69yW3mFG38be0QFSr/nZ8bQU/5oIIWY5Z3n
	H64eXIyjRYraieTsewMKOWalnhfhqq9HgK+4lNc/fKH3hiL9nQByGnJyAtGFyUfrchQYkIN0sdm
	vFCV8YXikOOBgTU2/TZtpPtWSb9LbfbohMCcmj5cdB6WT84/Kb1LMC/o1GfL4nXzoB8sUxOhU1D
	FoKXMCDvHbOWs6IXtyryVoij8bRiqHWBSkXECwmoZUqxisZrMGK1cCXkzUUBNhgfr2r8HPFS//N
	Q4j1yxRYt9hzL2Zki30cjptF4BMSabB48qdU0hDMPuJFMtVsKJiVCxTDCR4ambuGUvFrrx3yLF6
	wmJjXZXynx6CwPESDQ60/cOftYi+2TgmUQvDl74mQ5lQGFJE+fTUjFdqtApPPYBrsqu0F1gl1WI
	=
X-Received: by 2002:a17:903:1a27:b0:2f4:9af5:4b9b with SMTP id d9443c01a7336-2f58ccd69dbmr17251065ad.47.1797698391207;
        Sat, 19 Dec 2026 08:39:51 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm13576595ad.66.2026.12.19.08.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:39:50 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	v9fs@lists.linux.dev,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/2] 9p/rdma: free receive buffer on recv_done() error paths
Date: Sun, 20 Dec 2026 00:39:44 +0800
Message-ID: <672dacf7a578a53f7615ce558c60c24ca89b4741.1797697004.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1797697004.git.zong.carry@gmail.com>
References: <cover.1797697004.git.zong.carry@gmail.com>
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

In rdma_request(), once post_recv() succeeds the receive buffer
ownership moves from req->rc to rpl_context->rc and req->rc.sdata is
cleared to NULL.  When recv_done() later takes any of its error exits
(failed WC status, header parse failure, unknown tag, or duplicate
reply), it jumps to err_out and frees the small p9_rdma_context via
kfree(c) without freeing c->rc.  Each failed completion leaks an msize
slab buffer from client->fcall_cache.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, Soft-RoCE) by
returning 32 malformed/unknown-tag replies to 32 in-flight stat() calls
and unmounting:

  kmem_cache_destroy 9p-fcall-cache-1: Slab cache still has objects when called from p9_client_destroy+0x2d8/0x4b0
  WARNING: mm/slab_common.c:579 at kmem_cache_destroy+0x177/0x1a0
  Call Trace:
   p9_client_destroy+0x2d8/0x4b0
   v9fs_session_close+0x49/0x250
   v9fs_kill_super+0x4b/0x80

Copy the full req->rc fcall (including rc.cache, which kmalloc_obj()
leaves uninitialized) into rpl_context->rc in rdma_request() and call
p9_fcall_fini(&c->rc) on the err_out path of recv_done().

Tested against the Soft-RoCE reproducer on v7.4-rc5+ (d14d00a5fea1):
unmount completes without warning and kmemleak reports 0 leaked fcall
buffers.  Compile-tested on 9p-next (45cf2b26cf26) with KASAN and
-Werror.

Fixes: fc79d4b104f0 ("9p: rdma: RDMA Transport Support for 9P")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Note: releasing the request reference taken by p9_tag_lookup() on a
duplicate reply is tracked separately ("9p: put the request on a
duplicate RDMA reply") and is intentionally left untouched here.

 net/9p/trans_rdma.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/9p/trans_rdma.c b/net/9p/trans_rdma.c
index f4450e779a79..c60a2bb1d3a3 100644
--- a/net/9p/trans_rdma.c
+++ b/net/9p/trans_rdma.c
@@ -232,6 +232,7 @@ recv_done(struct ib_cq *cq, struct ib_wc *wc)
  err_out:
 	p9_debug(P9_DEBUG_ERROR, "req %p err %d status %d\n",
 			req, err, wc->status);
+	p9_fcall_fini(&c->rc);
 	spin_lock_irqsave(&rdma->req_lock, flags);
 	if (rdma->state < P9_RDMA_FLUSHING)
 		rdma->state = P9_RDMA_FLUSHING;
@@ -354,7 +355,7 @@ static int rdma_request(struct p9_client *client, struct p9_req_t *req)
 		err = -ENOMEM;
 		goto recv_error;
 	}
-	rpl_context->rc.sdata = req->rc.sdata;
+	rpl_context->rc = req->rc;
 
 	/*
 	 * Post a receive buffer for this request. We need to ensure
-- 
2.49.0

