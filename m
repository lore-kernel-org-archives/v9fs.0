Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698390;
	b=YQNxLOeQgGwE5WFE7xprcCTmB7YLgIEn9M1zYCT9w8czZXS1HZrUrIGhst/5B5s7KpnM
	 vvI7KrlYSY7Dt8b3AxgtHXPT6yj/hbKMiJyUPq00yy8a0ORw1QFZOV1t8b3FbzuRVs6/t
	 nXvuNsFxWLJ2HaYSjSx5JVPRhomcBg8ovd54dnRKGq5uM4EcBcUaTSgu/a2xZarf37mlF
	 D9ueOEYzOhDhATCndAMxbY6m2CbQNVnYHvpGZ75LJS9aiRKx3JrXz+mx4SoBSNTCLcHgo
	 k4dTTWEAl8rldbBewmy3vOVoCWg77tnK5Kfd1a5eg5HWvTzf90jpI2TYWWaQGa4UnfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PwP3WCZhvaP4kKAHIwLHbwwtv79EXzNuKZAKiu/11kM=;
	b=qfSrXkqhDiVhWUj4JFzC1RIPySSfCGz9PaFOHvDTjB+PN7ThQKVWlWwlhfUOMtqWvnVE
	 /HLnikvKw8S5H/1tHe6uwIjNEVySaD2L6/SaSaSRbYz/Fb8XB1JKG/5/tTSgviJZabmP7
	 8MEPzqTxKdkFp6X7k+NzZJj4ba7eBNVtt43FxmCTruB5oY8p+4WysEhEJpewqxVgDbSb0
	 xCl0ydi/P5Qmo1RvaIjZamJcx9w9px8/dIE4h6wq+ftrkeGdeU4SmwPO+1nZZcI0cH1ba
	 FLu8UJyeNXhOIWa9F2U0GUsukqHy8W1+tNL6/vx4clKbeVn4fhT5K9x2XJqV/uqmh0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/nd7+X1";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158FC606A333
	for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 16:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 158FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/nd7+X1
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f58417f925so4845225ad.1
        for <v9fs@lists.linux.dev>; Sat, 19 Dec 2026 08:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698389; x=1798303189; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PwP3WCZhvaP4kKAHIwLHbwwtv79EXzNuKZAKiu/11kM=;
        b=g/nd7+X12EodSavHYb1g5m4xv0s2vyQFbU0Jt/GnYwbpG6sq+w3ck1nAd2dTf07g/G
         IW1dmZUYTi53MvAP34/J4GNGuduumfYd3Yru0EyksnYvrKnxO+lR+78kdqkVm9zaH/NA
         5HHzmLsARvCAHrZPhE17TNwxyisu84qZmZk9o9FWwv428+tXDyLgGj0VNOJNTDorTqlS
         aN3pkjqJLGmongZNimaa1elk+NbkT/vFJ/TSAQGrejTh8w4/n0Un1he1jBB88xuNgbLy
         /0ps1ErT6p7nO++z9UzL32z5aCfd4GKPdSRIDuTOnUcpPGAf5laQJlStqBnCbLHqukxL
         AV2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698389; x=1798303189;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PwP3WCZhvaP4kKAHIwLHbwwtv79EXzNuKZAKiu/11kM=;
        b=dvEJpaXIqHCw9qU60/JfnO8SVJr1vhW1P45PdPTC3wIMR3UPWr/CkG9pUXnzhUjGrg
         0/qLuTa30W8FoVd92hgpsmCBc8jqfdXdqmqJObIFCiM8FVXEw55GS91tQp1LYVukr9hQ
         0ZmL6ouIkHuAQqv/kWlgk1pgMc4Ll8eEm4SXFFI6VwWMlpmMqt8yEH07ywxkm6W5AO87
         IwPqUwEBxBn70f55A2NcvrxyxSv09CKdcvYOHw79Vncnlzx3X/IlWb+TnQCxYGCWiC5p
         rxyj0xa6Cp96QSVtEaYAs1LvM/GAe3n3TPM3XftrVovbTNhmpdrZ8MMoKSyEaIQV8K/G
         U8Sg==
X-Forwarded-Encrypted: i=1; AL+hErErffBziSqtc5sn7euBsfmtUwEJ5ujMgFuOx3fasfb8wdztVOgdXU4er3T87CfYhhsK7FOr@lists.linux.dev
X-Gm-Message-State: AB4q+uGqip4CqGwAUiiFS2XoDt21HsitoIm+JhSQ4ZHRHd65eeL5Ya1u
	ZdnsBe5n6UJgzEkZ74Vis+njGXweEatNp+K4G6eQeM55nzEaRvfEy0HF
X-Gm-Gg: AZFdTZc6kINP9NgNyMGBQ07QIKFVEcD1Iv+83hFKSgpDnPsweXkYYmMhRhJcd46y+1R
	lrYSXlfo3JSPQOGGyznyjtD8m2yPom+X5pxj3cKlLFppZyrsUwG+ke/8HKyy52ZnsJyHUndP9gZ
	Eq4MN8NPJmSEOhWampLkMRaFMBBlBfVZ8d3fmBF1VhDyQYSGqHqrD+kKsRypZs7py3E7M6o9xNe
	HV/bD37PupdoZ06GYyclNbIeqPqXkzbIUb9fz+WJ50Eggk06xxqZstsfR51UJfDjDwaowdfqyd0
	/rQ8js+54r7/blq1aLkXgGhazWmO1dRvbrUlgI6hZilYsKQx7cQ7FL1aGyRpSbX0tHWYlpI1/wT
	PwzVnqLvaVzoK6OnVTcRdUGCX8HiUQ+oeUSdc8ZNq3goqSIIhWI8dHLN2eU4v4Vrfc0GnDH+hFv
	uyZ6AuLcGSkTJCQ0Xl7nBEhSF4iXLH2WsRo563ZxD6ie0YAimdMOxoPu29Uv14lZPw9c44kb40T
	4vPtlgxlvEbg1DDqEn3kT8E7SSGa/CJTx8m1IR1Ztn9vINpWZG6V83JFOXuctAWVk0S/gElJgtz
	s54hrdv7yWL1hU+rmDGf3h5RPtosE04KFVoEc/ZGfvCK4pWZu8mhm+rOgdA3w+2Fin2j5dtq4Zg
	=
X-Received: by 2002:a17:902:cecf:b0:2f3:fc8e:25ba with SMTP id d9443c01a7336-2f58d22180fmr17990055ad.71.1797698389132;
        Sat, 19 Dec 2026 08:39:49 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm13576595ad.66.2026.12.19.08.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:39:48 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	v9fs@lists.linux.dev,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 0/2] 9p/rdma: fix receive buffer leak and interrupted wait disconnect
Date: Sun, 20 Dec 2026 00:39:43 +0800
Message-ID: <cover.1797697004.git.zong.carry@gmail.com>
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

This series fixes two error-handling bugs in net/9p/trans_rdma.c, based
on 9p-next (45cf2b26cf26):

  1. Free the detached receive fcall buffer in recv_done() on error
     paths instead of leaking msize buffers from client->fcall_cache
     (copying the full req->rc including rc.cache into rpl_context->rc).
  2. Return -ERESTARTSYS rather than -EINTR when down_interruptible()
     on rq_sem or sq_sem is interrupted, matching p9_client_rpc() so a
     signalled waiter does not leave a healthy RDMA mount Disconnected.

Both fixes were tested with a Soft-RoCE reproducer on v7.4-rc5+
(d14d00a5fea1) and compile-tested on 9p-next (45cf2b26cf26) with KASAN
and -Werror.

Zong Cao (2):
  9p/rdma: free receive buffer on recv_done() error paths
  9p/rdma: return -ERESTARTSYS when semaphore wait is interrupted

 net/9p/trans_rdma.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)


base-commit: 45cf2b26cf260ce66b89c390245579527ae60782
-- 
2.49.0

