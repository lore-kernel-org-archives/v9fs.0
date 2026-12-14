Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263506;
	b=d9vLdhb6f8b8gW3AQAsYPjoZ9YXDTXFDpRnIAU4YvDFZR5SO0UFFK1bOqXBkxVJe4Z8O
	 PpjY3eK0VNHBsF+BSkXmhjNcoM01WNkURZO5eLBgu63drSyHwd1eVaG+lv5O8oEUbn+SW
	 gfxnHypBmN1VXkc1AMI1DgiaTBcs6T2t610kx6CeQVfyzPEM15phKknGnTcaj2A70p5Yp
	 QMTwgIsjJMKbShbLW8UTMf/QF4NWbcB4O/VmPPN2ptj/sQLxNGZJo+7C7qNeF5Kav92yV
	 XiMPW4tPdqoeUUm729U4mgruvpbFk+sBo/0VeAvvCmN5CeKX6tMKEle1h6Aj+Bnq+yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VdktwR4eLw5owfvGClwatdYZX9PbAtmR8R6snArSl98=;
	b=r58cVyi8htjh4AyDAU3+x9TuoaXRfzeLCy/TLYBambID8M19QI7EEoz//A1+DEYd7SWg
	 9RLRuOdp24hXS2bYdGTNd075ipM0d6/0mMsBYnvucQEq9x4JfDBXFTZMFsoRRYKtQGkLx
	 33QTj+rBeyX0ObAuU54xmExBx4XTdBgHlC7aitqZNwP3FQI34gXZR9H6/v+LEhvd1JP3m
	 HeQooFiu+7f1zB8LH/Jo7vgCHBonBPxVxMsal59IYF2LgZmuKEIabjFMpjiwea8cKcypj
	 Ls/UqPu5fV0RfzL6rjZ87UmJAcJ+TN++HHfvstTo+td8aeso7cGVdLLzvz7YQMRdbGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=H6qOMx2X;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EFF606A31D
	for <v9fs@lists.linux.dev>; Mon, 14 Dec 2026 15:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37EFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=H6qOMx2X
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35977485e9.2
        for <v9fs@lists.linux.dev>; Mon, 14 Dec 2026 07:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797263504; x=1797868304; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VdktwR4eLw5owfvGClwatdYZX9PbAtmR8R6snArSl98=;
        b=H6qOMx2XJdwDN0+NUA0Pw7hnborgVB8ziPMAr6MlraRz4TafcqGWq55q61S3WEUM+K
         4BFglsSBq4MrTvsWX9mFNV5I0Hs2O6nKU7ggtQqLevneOb/JiKilai3IzpNW+y2LVikE
         4z82YlnvG0YXzyWEA/bpm/BrUEtI7ZWTZwWro=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263504; x=1797868304;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VdktwR4eLw5owfvGClwatdYZX9PbAtmR8R6snArSl98=;
        b=tKFwLYUEefNwZPLooNgNqfr5pwkhiduauQc97SEdbSZSFSQP60t/2CwignGgk7tnfC
         KS3bHx4VJTuQa925M7o47gJ+xllPLxeYNgruXtSS+D+A96VILT2zyXXLTB9c5RDMbQ0V
         6qGkb8D+ayVIw84hVJjC5rhQVuDj/bTYWwqlR5NK9dDdKqesogvQ2MkX5fd35ianLU1e
         mpBvNuNSy/ahXiJCftJUziiqgAdpfZrDZ3eEzUkJsQxRsz3HORdWRo29dWucs2JdxlLc
         wx+K8npnwUBx2Wd90eSFQ8CjbrRFwprIB5g9CesDQr06mHuSMaAT73HTF6/Om0EcdMu5
         KwFw==
X-Forwarded-Encrypted: i=1; AL+hErEu5+4ht+Av6l4ZFuob5TW/hoVviZ+C/0ddy2h8ES+/QYjIVS+UVIKJnuk1ZIYcqUVml8Ld@lists.linux.dev
X-Gm-Message-State: APuU4Z/Ir7SaFdaWOOWOuKMVnI8OKRSpYTpGGE4MQwyc75TZMQqGROJn
	55BhzJo8dmEhH0b0gwBKhBV3O2tGaCwgYCa8RjP/hHKaUfc6AXL0K+j4K+VPaZaRAKk=
X-Gm-Gg: AZFdTZf1yUP32QGarAYsntmwf1zShYrrgLCY/oe9GS8Y7iUPtz5fSoz+m/Ft/9IKtnf
	MFJgQlDXzH0wB5i9vOp4csAvHKWq50SMPjye/Ve1Jx/FeHsHlz7KtCDXKYcoDJM/anrF173R59R
	WAAa816QesAqbBedXkYFfiEf0eOVctFWwWmItahh7e9saHU+Xt/185jjxM6rph2id7dyJ96A/Eb
	h2/d8E5l2R6jcCSiQqESmnJJxomjSi8HNehIcAE4ynWVc3JgcYyiZEEZsudvmYC3qLaAke5caYv
	GECeEeh0ZNX2cpPpBPTyNm5NQBukRnSQ3kbq7eKggnWnUbbDkEAPdEW6WUDLeau52I8LTTBye9o
	Fd9m0I25z2FeBn6GMuZphRMlElCx+lZHx0MUotrhnHwVGTVvbYgPpUxr5wtQ7zQINrq6d1Kdkb9
	b9IndLWkL6vMPnhD8i2oeeQtPa1RBhBh5dG1MEw+DV4JfnKT/OwTKfZIwMJQoUE8lVAEFwXtqEm
	WC3EeUdlxAdPUntz/bWdk9UC14a+Pt6EAJc2bPmWW5IbZ5Gja08kZsEVWqpLXIa/sBOYJml00td
	91L9VQz6h7WiylWK87Xgg3kvVHr0DgI/0rZ4hhrn2Lj24fQFCBZrcHQ/vDXROVH57r+FQHVnvxY
	BTkRamNY3pSayp+fyIHTmMqy98wEcc9cd16ABgxbyXS8=
X-Received: by 2002:a05:600c:4f83:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bc368754a5mr113560755e9.5.1797263504159;
        Mon, 14 Dec 2026 07:51:44 -0800 (PST)
Received: from [192.168.1.182] ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm324195495e9.3.2026.12.14.07.51.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:51:43 -0800 (PST)
Message-ID: <9adf8bde-1dfd-4b5a-9120-2c1efc5ac3ff@method-b.uk>
Date: Mon, 14 Dec 2026 15:51:42 +0000
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] 9p: fix data corruption with writeback caching during
 concurrent stat
To: Dominique Martinet <asmadeus@codewreck.org>,
 David Howells <dhowells@redhat.com>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>,
 Pierre Barre <pierre@barre.sh>, ericvh@kernel.org, lucho@ionkov.net,
 linux_oss@crudebyte.com, v9fs@lists.linux.dev, linux-kernel@vger.kernel.org,
 Linux kernel regressions list <regressions@lists.linux.dev>
References: <20251227083751.715152-1-pierre@barre.sh>
 <1667424.1771432276@warthog.procyon.org.uk>
 <e2c960ca-7b29-45e1-b650-849fc357f8b0@method-b.uk>
 <av2r8RSBGsPlDPPG@codewreck.org>
 <e1ebced6-011d-497e-88c2-349fa5e2a54f@leemhuis.info>
 <9e81be06-d779-47c4-8058-85ec4da66688@method-b.uk>
 <axhzQFYqapjVVEUZ@codewreck.org>
Content-Language: en-US
From: Michael Mulqueen <mike@method-b.uk>
In-Reply-To: <axhzQFYqapjVVEUZ@codewreck.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Dominique,

Thanks. The hang reproducer is below.

It runs 16 concurrent O_APPEND writers against one file on a cache=mmap
mount while another thread stats it, and prints "completed without
hang" if it gets through. On unpatched v7.4-rc6 it hangs with all 16
writers in the D state, with one waiting on writeback:

  [<0>] folio_wait_bit_common+0x134/0x360
  [<0>] folio_wait_bit_killable+0x18/0x30
  [<0>] folio_wait_writeback_killable+0x2b/0xa0
  [<0>] netfs_perform_write+0x138/0xaf0 [netfs]
  [<0>] netfs_buffered_write_iter_locked+0xf6/0x120 [netfs]
  [<0>] netfs_file_write_iter+0xd6/0x1a0 [netfs]
  [<0>] v9fs_file_write_iter+0x1b/0x40 [9p]

and the other 15 are queued behind it in netfs_start_io_write().

The requested patches will follow shortly.

--- concurrent-hang-repro.py ---
#!/usr/bin/env python3
# Run as root; needs diod.
import os, shutil, socket, subprocess, tempfile, threading, time

base = tempfile.mkdtemp(prefix="p9h.")
exp = base + "/export"
mnt = base + "/mnt"
os.mkdir(exp)
os.mkdir(mnt)

s = socket.socket()
s.bind(("127.0.0.1", 0))
port = s.getsockname()[1]
s.close()
srv = subprocess.Popen(
    ["diod", "-f", "-n", "-l", f"127.0.0.1:{port}", "-e", exp],
    stderr=subprocess.DEVNULL)
for _ in range(100):
    if srv.poll() is not None:
        raise SystemExit("diod exited")
    try:
        socket.create_connection(("127.0.0.1", port), 0.2).close()
        break
    except OSError:
        time.sleep(0.05)
else:
    srv.terminate()
    raise SystemExit("diod failed to start")

opts = (f"trans=tcp,port={port},version=9p2000.L,msize=524288,cache=mmap,"
        f"aname={exp},uname=root,access=any,ignoreqv")
subprocess.run(["mount", "-t", "9p", "-o", opts, "127.0.0.1", mnt],
               check=True)
log = mnt + "/app.log"


def poll():
    while True:
        try:
            os.stat(log)
        except OSError:
            pass
        time.sleep(0.05)


threading.Thread(target=poll, daemon=True).start()

for _ in range(24):
    try:
        os.unlink(log)
    except FileNotFoundError:
        pass
    open(log, "w").close()
    subprocess.run(
        ["sh", "-c",
         f"seq 1000 | xargs -P16 -I@ sh -c 'echo xxxxxxxx >> {log}'"])

print("completed without hang", flush=True)
subprocess.run(["umount", "-l", mnt], stderr=subprocess.DEVNULL)
srv.terminate()
shutil.rmtree(base, ignore_errors=True)

Cheers,
Mike

