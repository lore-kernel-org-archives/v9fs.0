Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484349;
	b=z/01Mnb2alX4I4byjTnDmrvomb76voguPH6pyBAf1qdi0PbTIg19Ck1xskoE5wWB7u2O
	 YHHlqLl0uM0Gg3bN36xGYd0JlQuTVv2z+DONmPGCmkLRVVYQFZkriAhNzoJ2Hx7JzytT6
	 7h0eVErI5I7O4SXNxfRdHbuhgBGTzPvCOJILeqD9djbhkvvtcOcC8mihWbx6aAd8M3bLF
	 HDVdzIh5EtmFx8ts9pKBpRm1QNc09O80zDeKyPvNq9z3L8vsrkXMn9ufXcVNGZOPZbI1T
	 29Aa6zfwylD18UW/iPTnIqpaD1x6CVPOSzKz7epbNnBkVOv/YQ8nzb1yeQI+i6Ru3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=knxPQZAONpdOc8blhXxwaFoUn/05Fv8wiV+/YTH19Zg=;
	b=WmjRVZCp4A131mHaB0Es9tbVZ7pdwO3tZD+uK4y6HeiBFQPLCLST1oQECa/6YKtnXbBz
	 HnMnoaNzOth2BPoJ/vU34+RHq3wivROIPJt6lUNIqPuBKoJNTksi4AHRoVdyubrP3AuSG
	 NN0i/9UCxQQeQNw4jrHjoZRg3/XyGJrI2Qt5ymeeCto74Yh+kjOmXKMGzSziTaMsstf0Y
	 s5Uo5UFhSlFGgFyz5ydKgEc1mY1eCwh6rWV/rZRkoARQPDrjf872kWHK9lDS/EE83X45V
	 XcIY6BoMmJbs9TPQ4zypu17cgegZdkrbMuBcLEiWEfBgweI6Ysh3fEqnzpzBOpzN8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cYF8xNzJ;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABE8606A31D
	for <v9fs@lists.linux.dev>; Thu, 17 Dec 2026 05:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cYF8xNzJ
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd69954c755so250873a12.3
        for <v9fs@lists.linux.dev>; Wed, 16 Dec 2026 21:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797484348; x=1798089148; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=knxPQZAONpdOc8blhXxwaFoUn/05Fv8wiV+/YTH19Zg=;
        b=cYF8xNzJ7A4FoDlx32g5KHPAQNfKUIEarxbeMNLvKC1xSJTDaZri+MNFbn2NQFGDio
         AdTr/a5WgU1VjQCPh5xu1acDiyovDn7mrwWlt7+eLUl9VjRvf0I+iqh4IT6tjTUwIr8k
         XZ1QXSpOI/nxvb+dYGvsS6z7nhq2YfVJcGDcWtHu67ABIktyJZBEvuVTfmISGJ036Rzv
         uz7k1K7oRArrefr+OR2Acstk6YpP6utbfUsE1MXGh1wkjfouX/J8g4g8//108booveZM
         ntZD5oNxeTIiOWhb03L/rX4vFbW0tdVq9Oy5/hieeCUo5TTYUpXQsyVLOqVg5Zb4fbR7
         sQNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484348; x=1798089148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=knxPQZAONpdOc8blhXxwaFoUn/05Fv8wiV+/YTH19Zg=;
        b=TB+1PKLeegZpG5TT49DGU1+jaclWEqQJ2DmZj7u7uLFcPdUSIUu8EJxhkE629hG76g
         aqM7TKsGd5XAssdUMhCZ+2ztIgIGYgit5aTmYRxasa86Qr2XeJiiRd+h59yII1zc3by4
         PZz7f7+Ez12saSUlk78pSQPBPmMGysD2VcBBbS/sfn9XwOlnyh7gJrZ/JYYHLM7s2kxl
         Yx4xXKYCe6mXc0Q/JsWi/A4h+sPTL/hl7yllEb4gvXlKE1r2BFdVwpAMc4CunMzS8zmr
         DEmw1mJoy5ie1srn5P7ANXn+ZwASiYtl09K7CkY7t5UBhAsAvnkFPJhy1koTNOnWPnD5
         KVag==
X-Gm-Message-State: AB4q+uEKsLM9CEUTo/3DV4ippexG7s35HZhqr5i9Lz7MVoL4JuSCeNy4
	z73bKdViSx7B5mzcK+t0E+8+8K7s0qxPLnsvG9w4fjVwJgUBsAX4VSCN6FemnWw3ego=
X-Gm-Gg: AZFdTZcsxK4/Zvuh42KZXPzE5pvTkjLBTcenUVnhGbukIlQ6WDz4cIzQDmyvBrJ1IZy
	Ys9aZEDW3syRfTw1pPXSvCdS1SCA2O53f0hdHHLiJazF69A5Eerhf5r8Gx249as+EnVC+gvqamg
	lRgL5pAXwRrIZIEg6hYY+7qeZzaIc9Ds0OkTDbcUWb/53axyrW7bMMIKKlE47CaqrqfSu61IeJf
	lWrJrqyT2AJvea1KERBTxZXrXs4YyBbLipdoHByekYkuWUAjpOz/cGUMJYvkNQxobuZIySG4/60
	ySMpKHxFae+6hc8/CrJ6eCcWWy2+BhMIUgKkJ3xmr2kh9akxo2J41fq/C2RjLvur+BIxvgjMQsH
	q0+xcdb6nnu464sk7tRRWKrgXY/OSvCCtSZG8IIYmt05zjIQ5+ObdstjANBakrVeyYVBvcitTDG
	Vsl7PEeld1PSFy1AhhysW0FeqNIqzQNTZv112sRQPa+FrOQSBNh9MqlZ/xZVqAxL18NcTC8M6qh
	fJnDlgxd/PlWxJfBbgNqVcXOjPGFxIkUYuindKHbv6OSOD1OiBOY3jlqxHaxkoEVrSbYzc0gz8V
	oydCX6f/+c9s+pYczceuyYgHmXWkObg2jKn8J/TYuhoHUwJxsrJHcEDBj7w0JX69/OJ0y4WYam7
	PaGDzQr9z0nLOMlzpCKWvZg==
X-Received: by 2002:a05:6a20:244e:b0:41d:f8b2:6b1d with SMTP id adf61e73a8af0-429e9384534mr872696637.41.1797484348181;
        Wed, 16 Dec 2026 21:12:28 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm4358631a12.10.2026.12.16.21.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:12:27 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: asmadeus@codewreck.org,
	ericvh@kernel.org,
	lucho@ionkov.net,
	linux_oss@crudebyte.com
Cc: v9fs@lists.linux.dev,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH] 9p: fix use-after-free of cachetag in caches_show()
Date: Thu, 17 Dec 2026 14:12:11 +0900
Message-ID: <20261217051211.288485-2-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217051211.288485-1-choam2426@78researchlab.com>
References: <20261217051211.288485-1-choam2426@78researchlab.com>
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

v9fs_session_close() frees v9ses->cachetag, uname and aname, and only
then takes v9fs_sessionlist_lock to remove the session from
v9fs_sessionlist. caches_show() walks that list under the same lock
and prints each session's cachetag with "%s". A read of
/sys/fs/9p/caches that runs while an fscache mount with a cachetag is
being unmounted can therefore find the session still on the list and
print the freed string:

  BUG: KASAN: slab-use-after-free in string+0x376/0x420
  Read of size 1 at addr ffff888002bdde80 by task f2-repro/89
  Call Trace:
   string+0x376/0x420
   vsnprintf+0x3ad/0x1660
   vscnprintf+0x12/0x30
   sysfs_emit_at+0x129/0x130
   caches_show+0x66/0xc0
   sysfs_kf_seq_show+0x28c/0x490
   seq_read_iter+0x2bc/0x1110
   vfs_read+0x6df/0xa10
   ksys_read+0xf7/0x1c0
  Freed by task 92:
   kfree+0x137/0x320
   v9fs_session_close+0xb4/0x220
   v9fs_kill_super+0x46/0x70
   deactivate_locked_super+0x9f/0x120
   cleanup_mnt+0x9a/0x130

The sysfs file is world readable, so the reader can be any local user.
The free side needs a user that can mount and unmount 9p.

Remove the session from the list before tearing it down, so that
caches_show() can no longer reach a session whose cachetag is about
to be freed. v9fs_session_close() is only called for sessions that
v9fs_session_init() has added to the list, and nothing else in the
function depends on the session being listed.

Tested on current mainline (7.4-rc7+) with KASAN, CONFIG_9P_FSCACHE=y
and QEMU 10.0 virtio-9p shares, with 4 threads mounting and unmounting
cache=fscache,cachetag=... mounts in a loop while 4 uid 1000 processes
read /sys/fs/9p/caches. Without this patch KASAN reported the
use-after-free in 6 out of 6 runs, about one second into each run.
With it, 5 runs of 60 seconds (27,420 mount/umount cycles in total)
reported nothing, and basic read/write on cache=fscache and
cache=none mounts still worked.

The issue was found with an AI-assisted code review, and the analysis,
fix and testing were done with an AI coding assistant.

Fixes: 60e78d2c993e ("9p: Add fscache support to 9p")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
 fs/9p/v9fs.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/fs/9p/v9fs.c b/fs/9p/v9fs.c
index b30ca5145..7b0ef970a 100644
--- a/fs/9p/v9fs.c
+++ b/fs/9p/v9fs.c
@@ -565,6 +565,15 @@ struct p9_fid *v9fs_session_init(struct v9fs_session_info *v9ses,
 
 void v9fs_session_close(struct v9fs_session_info *v9ses)
 {
+	/*
+	 * Unlink the session first: caches_show() walks the list under
+	 * v9fs_sessionlist_lock and prints v9ses->cachetag, which is freed
+	 * below.
+	 */
+	spin_lock(&v9fs_sessionlist_lock);
+	list_del(&v9ses->slist);
+	spin_unlock(&v9fs_sessionlist_lock);
+
 	if (v9ses->clnt) {
 		p9_client_destroy(v9ses->clnt);
 		v9ses->clnt = NULL;
@@ -576,10 +585,6 @@ void v9fs_session_close(struct v9fs_session_info *v9ses)
 #endif
 	kfree(v9ses->uname);
 	kfree(v9ses->aname);
-
-	spin_lock(&v9fs_sessionlist_lock);
-	list_del(&v9ses->slist);
-	spin_unlock(&v9fs_sessionlist_lock);
 }
 
 /**
-- 
2.47.3

