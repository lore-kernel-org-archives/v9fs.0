Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796023257;
	b=h1FJsBUU0kYO+Bl11RRAwX0Zfw1ry3ryqkmpH9WMrzEU86JPbBkzdeV1GgIJnfzCTKJJ
	 Fi02KIczlKrCXYJxeE2AGOjbemO1W35Ldm3tVtT/vDFmWp/myDamDNZ/ddtAQtKWszHBO
	 1qUhjznP4IiLxFabZMEN1vzN5uDsorEcifFXpLruH3kntOjmgHy/atVwYZVELPqX1bWQ9
	 0vh1yv/avVPW0jf+zsH16MU2tHTd1XMFGpfBqPJnBo+VLIC8rEMecUc33hkw36w7e8hNd
	 ZEio/CBXa9kpDYXYdHAUG1k6iu6YDQPgOWmiKuDdTP4aTT1e2xqA77PZ/RqQ1MNyrKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=kJXGJlrXKvx6KfeoopAYRvLqTbRszOVHB2q/x6KXwZA=;
	b=BNNjINN6GuNHzr7T5qKhPJqB/7N3St9ASH4P4UO4ODVm/Rud9bSJpltMqqAcyjkNOSyz
	 3GBZoVo3TXxv4vz2CZSFUaZFdVOzBltFTTmGXOGqiOCecLUxKSUsfw3ZifoG4vivzSZeW
	 K/EoRcLnfJ86SgW9Dr+Yoc6+Ax5m8psNKAQ5G0s0nljFsP0FpY+YQkieZJ5eMdZdpzlfV
	 RBpU4Q24kqutpOR2gB+wZVrHgLKIQFfF+i2+zwwBTPi+Yeu/1VAZtVY1z3ncAHrAZFAIj
	 hJgHwJzNcuXIvlSuaOrbsrxcGrHdk5Cutx1GgJaIWSGfD6BIS8z4Y3wIir9Ms9RC7QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqYGbFOS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78ACD606A327
	for <v9fs@lists.linux.dev>; Mon, 30 Nov 2026 07:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78ACD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqYGbFOS
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8631e07b756so5712579a34.3
        for <v9fs@lists.linux.dev>; Sun, 29 Nov 2026 23:20:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796023256; cv=none;
        d=google.com; s=arc-20260327;
        b=p37ueuYhXxSkLNbkKnoNB3bucIuBB8AvIS9EjDbagwePvHKNL2RbYssL3QDMHAiEvm
         9dh8NI1ZurmyVj9MREN6d6MMBeFAUlhqGXmb7f64BFyOFUYtu+yIh5zWQeM0/adwVRdj
         UmZFjrtEf4WX3cRULnYZ0d/2VzKbpViVhRz+Ev1nDSENq6NNPjvVOBZAXN87NaVSec5T
         bnQf6TKqS+5oLjfWulYwfrTaRYXbftCBLIhYaQfTYfVhyYHr+hETLs9FuKcVZ0j/ZLL7
         LDE9pIZ39F1G6uFq3v+ZcAjCz5d6pSyZThBnV0jRtT69wsymCy8hEpk8NHWIvhkq/BZe
         YQNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=kJXGJlrXKvx6KfeoopAYRvLqTbRszOVHB2q/x6KXwZA=;
        fh=/Hpk7CItJiJsaB+EgVQTDOOhHL1VRVgtjeBZCqWOx9s=;
        b=QWfzvY9dxFbnSlHFl09IhA2OQJV+mioRRsgKsJ5Mi62qRprwYLRbqry/VGxj7704bi
         DiXJboyHmTuf6siUIIUHMYKk7mKpS8PjvXX1mOBkg5VWOmsirJQUI2EkuaRIzNWGoEtO
         OyDTPx7/y8+E03KyGNKfVPbVWvhOUcwdBPTmEQsA1yEQN4Ufm8Mtg37sdOM+kKmeDssZ
         /WnvxFVH5Vg/Te8bLtb+8pCl/vCTAwMs0rvsgDmLwo5i9z77oMdm3iowdwV45xWpn0PL
         2coEkkkM6O7+SE1m8Y1R7jyQGDPzPn3dtYFUISUtiDjzl0KvIHSOl/1vx5IVH4so73fi
         JvGg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796023256; x=1796628056; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kJXGJlrXKvx6KfeoopAYRvLqTbRszOVHB2q/x6KXwZA=;
        b=rqYGbFOSlXXFzWUKnQNz74SN5KKYve6Cvbq4wGoxnhxrSCOjpLbXV5u+YePWEBSqJH
         /rxra2eF+FxMf9BsZH4jlkgczXpELOPPYeRLb1AH932Sl2k8Hwbdj9Zndo0G1PJ4zqQj
         j6cFuqBVmnlEzkeMB4aZ6gxIN7zIDbQ5PjBQQX1S+pX+SBax1ktm8Zh/Ut6OLkHQcf1T
         LNiodFwChdnsFP3ZIgOySl2U6eryEEbpERZ/2AsA6zuiu2Kz+Jmmelb29aoaILM3xFrS
         g9AMGmS9bCqmoK9rnjZkydGMmrk7Ag9csW3p+eYpACPOeTciOfpTthXUDHD4llSaGDBF
         t2Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023256; x=1796628056;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kJXGJlrXKvx6KfeoopAYRvLqTbRszOVHB2q/x6KXwZA=;
        b=KdpMZYYaDISjRyCSxjwAibCzy8Fms9Z4WwDGVarOo4LvFIGGHTTw5is02/GL3b4Ucf
         Cpy7XZEq0UZgnXrybLSzeruYps6GEHNMHJkms40hvZEISxuHa1RSjOQJ+JloxuMzB7Zq
         zEh1sucpZG1nyS+y1X82JHW+JyoVRgqrR+tqeLwxG89Lh8saIG1xFP4Ttr6WP4BqJdju
         EvEHzhIboEGRxGu9Ch83imUPjYkty5f5q5UXCMFiBfaNZXEKtI897IhpxaakPLdybXMR
         M4K19rm40zsH4Dz2iBSywxTJvcdWq4gZEK/l5YjQbHoX4G2MLPVDjW9mJO3iZFrvx+L6
         AxBA==
X-Gm-Message-State: APuU4Z8HnSjOpxBQYYyeXd4u4sa7yUG3mAu4Zg6CwwhRT33TYeS/GojD
	HrSYACFNFCczvlzY6ui2lQ7nA+bOQ0jVWekABZSgp+A2Lf7oKGUQS1Qqk6GVyyXoTjj56pu7Hv6
	koySeuQJybfCsq1bHjmRqCAi44pcXW+c=
X-Gm-Gg: AZFdTZfEBy6kOGK9Pd2iCVU3BeXM2vn4fv/mWmwLK6tAaLpTvG/VV1uhYIa8leFN6+1
	b59DOsTArCJ0gT2x/X3MPMUhy7MpNfGVYVqtNDfWt+0pmeFbKZV7jRmK5bEI9xO1ZgTyTTDCfSf
	nAAZTkPtLEsCatjFiy9J/TTLGZbBxTD1BpdLU4W1y9mlwSNzhyTsX4RBHe/lwjaDOlc879yJFCz
	pX3ScBg1Bo46Ct1DAsIh+n/IixR3GU4f8hHYcHafZsc29/wuAxk2668ofdk+gWRdMx7VtuuXfKB
	GXcwLEdEw704awZNc6l/pDxhEeA18XCgFJp1udUkj/89JvLp4cdORK7ukDw19mErgkkJsn8ulK1
	hca/b79eneEZ9Ygrl6dohcY4MrbNnzaJkaaggrkunxljin5V3p0FCLsv3Ql1fG0o1l0g=
X-Received: by 2002:a05:6830:44a2:b0:862:bda5:b88b with SMTP id
 46e09a7af769-86315a0c16cmr34519292a34.21.1796023256413; Sun, 29 Nov 2026
 23:20:56 -0800 (PST)
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Forest Huang <foresthuang3@gmail.com>
Date: Mon, 30 Nov 2026 15:20:23 +0800
X-Gm-Features: Aa3M54qvSUYRiIWgU4idayeZFUyjn9bqlJSSa9Whf-cGkbkuz-M-jBe8GlA34W4
Message-ID: <CA+_=DuStXtMT6dpV+qT8__WMKhHC0UgMhPvAbUB8SmXtXT9SDg@mail.gmail.com>
Subject: [PATCH] 9p: reject zero-count RWRITE replies
To: Eric Van Hensbergen <ericvh@kernel.org>, Latchesar Ionkov <lucho@ionkov.net>, 
	Dominique Martinet <asmadeus@codewreck.org>, Christian Schoenebeck <linux_oss@crudebyte.com>
Cc: v9fs@lists.linux.dev, netfs@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

p9_client_write() loops until the input iterator is drained.  It
rejects a reply count larger than the request, but accepts a zero count
for a non-empty TWRITE.  With written == 0 the revert is a no-op,
total and offset do not change, and the loop sends the same TWRITE
again.  A 9p server that keeps returning RWRITE.count = 0 therefore
keeps the caller in the kernel without making progress.

The same zero-count reply is also accepted by
p9_client_write_subreq().  There it reaches
netfs_write_subrequest_terminated() as a successful zero-byte
transfer, which can make netfs reissue the write instead of failing
it.

The trigger is a userland 9p2000.L server plus a mount and a single
write(2).  It is transport independent: the loop is in the generic
client, so trans=fd, trans=tcp, trans=unix and virtio-9p all reach it.
This is a client-side denial of service.  No memory corruption or
privilege escalation is demonstrated.  While the server keeps
returning zero, the write syscall does not return and the task stays
runnable; signal delivery is delayed by the p9_client_rpc() signal
window, but the task is not claimed to be unconditionally unkillable.

Reject a zero count with -EIO in both RWRITE consumers.  -EIO matches
the existing oversize-reply handling, and the iterator is reverted by
the same amount used on the existing error path.  The subreq helper
also gets the matching check, plus a corrected format specifier and
debug argument.  The existing oversize guard is from 0f1db7dee200, but
that change did not add a zero-progress check to the write loop.

HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
source version: Linux 7.4.0-rc4
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           6.2.0, x86-64 TCG

Console output:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/console-output.txt
Kernel config:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/kernel-config.txt
PoC source:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/poc.c
Init harness:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/init.c
Fixed-kernel console:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/fixed-console-output.txt

To reproduce, build the test kernel from the commit above with the
attached config:

    mkdir -p build
    cp kernel-config.txt build/.config
    make O=build olddefconfig
    make O=build -j"$(nproc)" bzImage

Compile the PoC and the init harness, then create an initramfs:

    gcc -static -O2 -Wall -Wextra -Werror -o verify9p poc.c
    gcc -static -O2 -Wall -Wextra -o init init.c
    mkdir -p rootfs/bin rootfs/dev rootfs/proc rootfs/sys rootfs/tmp \
        rootfs/mnt/a rootfs/mnt/b rootfs/mnt/c rootfs/mnt/d
    cp verify9p init rootfs/
    chmod 0755 rootfs/init rootfs/verify9p
    (cd rootfs && find . -print0 | cpio --null -o -H newc | \
        gzip -9) > initramfs.cpio.gz

Boot the guest:

    qemu-system-x86_64 -machine q35 -cpu max -smp 2 -m 2048 \
        -kernel build/arch/x86/boot/bzImage \
        -initrd initramfs.cpio.gz \
        -append 'console=ttyS0 loglevel=7 rdinit=/init panic=1 oops=panic' \
        -nographic -no-reboot -monitor none -display none

The init harness runs zero-kill, zero-fix, exact-count control and
oversize control.  The attached config enables CONFIG_NET_9P,
CONFIG_NET_9P_FD and CONFIG_9P_FS.

On the unmodified kernel the zero-kill run established 36 identical
TWRITEs and kept issuing them after SIGKILL: the log shows
SIGKILL_PENDING with the writer still alive and twrites growing from 38
to 4562.  The exact-count control completed with one TWRITE and a
4096-byte write; the oversize control returned EIO after one TWRITE.

With this patch the zero-count scenarios return EIO immediately
("bogus RWRITE count 0 for non-empty TWRITE"), while the exact-count
and oversize controls keep their previous results.

Fixes: 070b3656cf22 ("9p: switch p9_client_write() to passing it
struct iov_iter *")
Fixes: 5fb70e7275a6 ("netfs, 9p: Implement helpers for new write code")
Cc: stable@vger.kernel.org
Signed-off-by: ForestHYS <foresthuang3@gmail.com>
---

Validation: scripts/checkpatch.pl --no-tree --strict reports no errors
or warnings, and git apply --check succeeds.  The patched kernel was
built and booted in QEMU; zero-kill and zero-fix returned EIO, and the
exact-count and oversize controls passed.

diff --git a/net/9p/client.c b/net/9p/client.c
index e63e8c2a8..dd90490f8 100644
--- a/net/9p/client.c
+++ b/net/9p/client.c
@@ -1551,6 +1551,13 @@ p9_client_write(struct p9_fid *fid, u64 offset,
struct iov_iter *from, int *err)
  p9_req_put(clnt, req);
  break;
  }
+ if (!written) {
+ pr_err("bogus RWRITE count 0 for non-empty TWRITE\n");
+ *err = -EIO;
+ iov_iter_revert(from, count - iov_iter_count(from));
+ p9_req_put(clnt, req);
+ break;
+ }

  p9_debug(P9_DEBUG_9P, "<<< RWRITE count %u\n", written);

@@ -1600,11 +1607,14 @@ p9_client_write_subreq(struct
netfs_io_subrequest *subreq)
  }

  if (written > len) {
- pr_err("bogus RWRITE count (%d > %u)\n", written, len);
+ pr_err("bogus RWRITE count (%d > %d)\n", written, len);
+ written = -EIO;
+ } else if (len > 0 && written <= 0) {
+ pr_err("bogus RWRITE count %d for non-empty TWRITE\n", written);
  written = -EIO;
  }

- p9_debug(P9_DEBUG_9P, "<<< RWRITE count %d\n", len);
+ p9_debug(P9_DEBUG_9P, "<<< RWRITE count %d\n", written);

  p9_req_put(clnt, req);
  netfs_write_subrequest_terminated(subreq, written);

Thanks,

Forest Huang
