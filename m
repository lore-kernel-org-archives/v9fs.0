Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483414;
	b=OVc4C36V2Ufu/peBOOkoxx3zDDkyxgEUnQLohpXbCkn22PvpSca/M7OaM90wwm8HHD83
	 6CZ9it4x1IsDngPyV+LMsH7qz6ul486j4XyURGN0mw1kzdu0QQMglsR7yw2uJniWmaEdG
	 j75LP5tKgFQaRIcfHxWeAuO0UsinjuLwZED6XknSxoUEoxF9YROiSg+inqfFfHL9VtgjJ
	 TUkVt7GYzXrkpLLNTr9cFo5bXczS4anMSE3rJDDAFBc52dUxQzXh9p8lcvAwB2ZZcjsAd
	 InWKTWfBhFfwiShCewhZB+oU7RDHLtDZ3GKonULzHzwmT/lLSnZYQgT23BctNxKl7bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zEsx01FKMAVOQfsuSVFe+LENrPnvZSRVuM3ekNIdfxE=;
	b=WZZxHXHPjbIxNmatlvhM4gcfPLCi6bvWZVmU4ng+AIs/b6T0LRFuDHnjyDWmM7KS7z9X
	 XP4M5VhxRY6K4/gojLO3JGtMrGRlhznV2P0ELSjNoRy+pUocumRUfNJDdURABnl7owMoG
	 UzqKilL2FCWc2FeUoX0wuikLFByja/3lWD4jqye0fLr16nVF5hynWnub84FgfPtPI3+iT
	 Rs0JT03wz+7LfxvQcjlx9PQqWutxptsttPHifd8cvWlOh74eetxTat26/uxMtPNqfTItx
	 REuwh3XtWE/R2LtfHglx8fb53hPADS0LbI87O2kTYYjOvYgxK1LEfP0rwmj0r35/s7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ACDNKMe0;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E75606A31D
	for <v9fs@lists.linux.dev>; Thu, 17 Dec 2026 04:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ACDNKMe0
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so390664c88.0
        for <v9fs@lists.linux.dev>; Wed, 16 Dec 2026 20:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797483413; x=1798088213; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zEsx01FKMAVOQfsuSVFe+LENrPnvZSRVuM3ekNIdfxE=;
        b=ACDNKMe0Q7oSxJDwSaD0MFP/D6iJL5pN5fB9R/pNm9eWI8mfQ7A1S0lMOHcwRLu7XX
         mS0wZtyCWr2/C/Wuv+FwKeC7pj1c7PX2MPQr0ai/C393dWtLLEEcA3exFLgrAGtliqoX
         pbM6O6ILkqwcv7yymiiaYLtLYAsGJyTxCs9QJRgQ0eA7CO6z/ih7WHwkRCr19MnQc/4c
         c3zwr5tdhNigmc6DhosP8gcNL+rV7KiUhK6cPZHLawsyWgAcMloRVza8D9NqT8kxFuuS
         a0SU008EerbIUBgfPaQIVKn+74hJGFTWiqcopdECjI3CCJhuHXtQ/fmfAHRnb8v6Ft0P
         kDJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483413; x=1798088213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zEsx01FKMAVOQfsuSVFe+LENrPnvZSRVuM3ekNIdfxE=;
        b=Ob1B+slKXn6MD2CPIXjrOjwSFQ5sX2x3WB5gPZqvcQSFHGVAMa+qGG1c5kRml/2n9x
         +7LmAwOVC0qaoGQwCLdOENW9kxSqeqECBjlfgQ4glGjCm3afC7afplm2osRScK5/8UWn
         XGJwGbRJV5YSDt78JZmEVkpC/8Ogy2b7tnqx3MxMn3BttsBn+d1OGX3PaUdHmQQEMxAb
         S1IU8cWgco7syplohUNiSRk4JWWEDaXZ5LaXM2hnsD6y0UNfyHtKUlyn8LYXFltzNOE3
         TOTQyv6NBBlSZn1phfis0j+BZj8MSG9XmcmzX9CwIaWKmeZTCRBFUqcRxjKmufwg2hF5
         6MDw==
X-Gm-Message-State: AB4q+uEm7+5q6yK4j9wlPQfl5fwfp47ZKgrZ1o6hJNoOePr6kDpSPVwV
	tagkgmDDlbP6LH8IauXHjm7zYd05iPNK/El5DIzyZH1/oVEOLDj/K8gOB9l/n5bzpx2ZqqJUNFK
	6jqLTCpY=
X-Gm-Gg: AZFdTZe1bSFpcNHuR4LShuEoWyvhET7qYHkktGO0PFWDX7slpB7Ng2xn/xZyHpYaMa5
	Ufun3GAa3ImHmOqviREEK5J0e3mW6HDazFFa18JSidZbz1kCElPlxaJ643oLIM0hCoYWKl+cffY
	mhYLYag0vUI5wVbFvLmG1seliv7Y5z8LHFGTuCKNLoMM+mB7Mv3X+HYDv92ZpKeDDYjp8W0a7Cx
	CigjdoarsNx3FyLYZqiPbNeHtSsct/hWQjSvmyr5phA1TyUJlRMxTnDZuFNpIw2Ejg+GcWsJ0fk
	h3+RugVcjU8yoYc0HyOUtnF5kf3MfQurJYC9l+IAaa8p/+8d5QNCdw9RaD5z6zYCdq8lLyQUnPU
	xo4ru9SqCNw7HNn93l2IBhZoqFbVgUnV+Tti2fmeWZbJ7irZtq84KMWaQqfg6UU/07K1H6Ocp5C
	C58cBEAkT9vzkcx5+jJbwShuY2Fw5TUc6MWsRJzlqmIM5QEeFMH2EZqGknZqwkps8ua7jSHs8Wl
	mCZ986QRr6MyztYm3YyygroNPEMya9/IrzC9WxRRscK2ZVToK0jXSdEePX9zv22rhqBIuubkWqT
	ul8wAMJqP/u3q43b4WG/cpkLRVuWPy5ZxM1osWonuCYX6pMm5EK5nSC2PolvG5PsjSp+4Lb8KHK
	HmZw3VuVNNpWB7+mzOvlyPyk=
X-Received: by 2002:a05:701a:cbc6:20b0:1b7:7637:250a with SMTP id a92af1059eb24-1bc0788f60bmr599636c88.8.1797483412689;
        Wed, 16 Dec 2026 20:56:52 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm15636314c88.14.2026.12.16.20.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:56:52 -0800 (PST)
From: 78syh <choam2426@78researchlab.com>
To: Dominique Martinet <asmadeus@codewreck.org>,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Christian Schoenebeck <linux_oss@crudebyte.com>
Cc: v9fs@lists.linux.dev,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH] 9p/trans_virtio: fix request refcount underflow on interrupted ring wait
Date: Thu, 17 Dec 2026 13:56:21 +0900
Message-ID: <20261217045621.287964-1-choam2426@78researchlab.com>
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

From: Yonghun Shin <choam2426@78researchlab.com>

p9_virtio_zc_request() marks the request REQ_STATUS_SENT before it
tries to add it to the virtqueue. If the ring is full, it sleeps in
io_wait_event_killable() waiting for ring space. When that wait is
interrupted by a fatal signal, the request was never queued, so the
error path drops the transport's ("reply") reference because no reply
will ever come.

The caller, p9_client_zc_rpc(), then sees -ERESTARTSYS on a connected
client and calls p9_client_flush(). Since the status is still
REQ_STATUS_SENT, p9_client_flush() calls p9_virtio_cancelled(), which
drops the same reply reference a second time. The caller finally drops
its own reference in the reterr path, so the request takes three puts
for two references:

  refcount_t: underflow; use-after-free.
  WARNING: lib/refcount.c:37 at refcount_warn_saturate+0xad/0xe0
  Call Trace:
   p9_req_put+0x18a/0x1f0
   p9_client_zc_rpc.constprop.0+0x32d/0x810
   ...

The second put frees the request back to p9_req_cache, so the last put
runs on a freed object. If the object was reallocated for a new request
in between, the stale put drops a reference of that new request and
frees it while it is still in flight.

No special privilege is needed: an unprivileged user with read access
to a virtio 9p mount can fill the ring with concurrent zero-copy reads
from many threads and SIGKILL threads waiting for ring space.

Only mark the request as sent once it has actually been added to the
virtqueue. This is done under chan->lock, which req_done() also takes,
so a reply cannot be processed before the status is set. An
interrupted ring wait now leaves the status at REQ_STATUS_ALLOC, so
p9_client_flush() does not call ->cancelled() and the reply reference
is dropped exactly once, by the error path in p9_virtio_zc_request().

Tested on current mainline (7.4-rc7+) with KASAN and a QEMU 10.0
virtio-9p share, running the reproducer as uid 1000. Without this patch
the refcount underflow warning triggered in 2 out of 2 runs. With it,
3 runs (1300 kill rounds in total) produced no warning and every
reader exited.

The issue was found with an AI-assisted code review, and the analysis,
fix and testing were done with an AI coding assistant.

Fixes: 728356dedeff ("9p: Add refcount to p9_req_t")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
 net/9p/trans_virtio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
index 9fa63e3eb..efd642c6b 100644
--- a/net/9p/trans_virtio.c
+++ b/net/9p/trans_virtio.c
@@ -467,7 +467,6 @@ p9_virtio_zc_request(struct p9_client *client, struct p9_req_t *req,
 			inlen = n;
 		}
 	}
-	WRITE_ONCE(req->status, REQ_STATUS_SENT);
 req_retry_pinned:
 	spin_lock_irqsave(&chan->lock, flags);
 
@@ -526,6 +525,7 @@ p9_virtio_zc_request(struct p9_client *client, struct p9_req_t *req,
 			goto err_out;
 		}
 	}
+	WRITE_ONCE(req->status, REQ_STATUS_SENT);
 	virtqueue_kick(chan->vq);
 	spin_unlock_irqrestore(&chan->lock, flags);
 	kicked = 1;
-- 
2.47.3

