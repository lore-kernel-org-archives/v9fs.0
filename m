Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426940;
	b=beKODyMFVQ8ONv1rpc1N1Be/6QJgwz6UDN6eBalnkGQpvaextiCWzV6+RLP/g5OghzNK
	 UtYirpG2NBX64hgjU/2kAbjF8wexGFK7K5UkYpEw2Fmnf3uz7LABeJtDTgyfxcyV1iTao
	 63J9vj4b9LHs7y9N0sVZI7tnJ0g1FKDwF/AkpUdwfVM5L7hr8ZI9BWBlBX9ZL7an4SiX0
	 9T+psSQp3gc8VUdD9hy65CYVAgZPsDGuTlUmWqxJZyy/oyORYOkiyKHG+ME2FQ3Xy6+rY
	 cXN4bA1ZN81lcOg7iI93x/C+2Zl6ivi5CNe4cagLjJJV4XVNwylFutCEzAqPQs0hmaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426940;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PHklkqrKULlAPTIE3JOGaU4pjmWJCLCKEgoo95p6IFc=;
	b=MHklTmU4YR8PhX7wTcsHqk0eNroqNbkLIJmw+qxhurSUjk64txP669mhCteLiB1fVHZ1
	 7yj1U9gjwa5rmYf/EoN22KNJudVeVAo14V4b9B5Ui6O+zpbTbrEK7AiVlYPHQ8jXZwA7K
	 n9yjGjtRDpBQUhRUeva2x5cQ2/NtiTCZhRFzlnooWzJwo+Hfhqc6U8pHejFWUqviYK+Xy
	 G56BpcHePBZx9ZAMNzL0WBWhp3K8JX97uk81hlHtz68hG5usp3KdQ/r6qKwLrEEJJyg1P
	 LswegDMiDqHHG2qI9fhSo7yuTD2MK0JAT/ejc/RdGjjMnnFyclIbhZ+124jjD1bTHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382CF606A337
	for <v9fs@lists.linux.dev>; Wed, 16 Dec 2026 13:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382CF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86622c42ff7so365114a34.1
        for <v9fs@lists.linux.dev>; Wed, 16 Dec 2026 05:15:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426939; x=1798031739;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHklkqrKULlAPTIE3JOGaU4pjmWJCLCKEgoo95p6IFc=;
        b=RnDuWQfxLAJpqsaQ2JYW1eMXAJ1a29WwJ5QLbCSQL7WWFP3WO4z0/uX8ne2rOZ6lda
         aQsJDjwiTKoAKTBSzDxLSeuhfjPIC/3ZX2PvkLZsq7uYR6p7JhJFYVJvhckA8qmgcG6f
         WZ1QYelULYbasYX0zpKwPrFWX1747opMmsyp2o+aG1Q5TL7pTb/YyjJ5xAl5a2RzxShf
         P/bnBRCBfj7Gz6B0SaHQSNd48sFmctkl0/ZsgTAtj+c1GMbSbVKYs0XN95YLkC3jYKzo
         +/YxfGYqoXSXM+N7s4jmAt6slXz/Yx1C/FlzRtktXEUzgSQKtP2j4vtsIp4/qUaaQbA6
         ndGA==
X-Forwarded-Encrypted: i=1; AL+hErEIABauxJalvHpBfrxLlEUBNfwf3jdNMz5tNN9fhXRUt5PB401m54yEwYfBzD7Z/1xX2uQ/@lists.linux.dev
X-Gm-Message-State: AB4q+uEroVSA66/dQBaKWRWSysrdAs9aJ7Bf9aru7r6b0csvRUky/KDa
	nAb+oH3E3G8ATS97IGNMRSSVBg0O94y0FjYMdmfRG9UiIbaAp/2rous2s7PiUcp6WTC+22hZoUJ
	2nkWqwZSMsXhH1DZ24oA8iT65EOP6yvo+evhx4Uih8EEGWefYoQ/pT96USp4=
X-Mailing-List: v9fs@lists.linux.dev
List-Id: <v9fs.lists.linux.dev>
List-Post: <mailto:v9fs@lists.linux.dev>
List-Help: <mailto:v9fs+help@lists.linux.dev>
List-Subscribe: <mailto:v9fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:v9fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:v9fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:6aea:b0:6e2:2dcf:2cd4 with SMTP id
 006d021491bc7-71fedf8cd53mr1557570eaf.16.1797426939197; Wed, 16 Dec 2026
 05:15:39 -0800 (PST)
Date: Wed, 16 Dec 2026 05:15:39 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b228efb.4d0c2b3a.33b95a.0006.GAE@google.com>
Subject: [syzbot] [v9fs?] [overlayfs?] WARNING in ovl_create_real (5)
From: syzbot <syzbot+5fd970d204dd5e944326@syzkaller.appspotmail.com>
To: amir73il@gmail.com, asmadeus@codewreck.org, dennylin0707@gmail.com, 
	ericvh@kernel.org, linux-kernel@vger.kernel.org, 
	linux-unionfs@vger.kernel.org, lucho@ionkov.net, mason@kernel.org, 
	miklos@szeredi.hu, syzkaller-bugs@googlegroups.com, v9fs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    4ec72f133408 Merge tag 'pci-v7.4-fixes-2' of git://git.ker..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=143b0bea580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=7bf37511ce654f4a
dashboard link: https://syzkaller.appspot.com/bug?extid=5fd970d204dd5e944326
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=101df3d9580000

The issue was bisected by AI to:

commit e803c82dcdd15e87b48fca1ea8d2cfe6a7ed83d4
Author: Chris Mason <mason@kernel.org>
Date:   Fri Oct 16 21:17:21 2026 +0000

    ovl: fix whiteout creation in casefolded directories

reasoning:      https://syzkaller.appspot.com/ai_job?id=c26a876e-6bf4-4814-9a4f-a8782e2660f9

AI-generated root cause summary:
When an overlayfs mount uses a 9p2000.u filesystem mounted with cache=none as
its upper/work directory, ovl_make_workdir() fails to detect it as a remote
upper filesystem because v9fs_dentry_operations lacks .d_revalidate (making
ovl_dentry_remote() false), and falls back to index=off and nfs_export=off.
During unlinkat, ovl_whiteout() creates ofs->whiteout via mknod and then
attempts to create a shared hardlink to it via ovl_create_temp() ->
ovl_create_real() -> ovl_do_link() -> vfs_link() -> v9fs_vfs_link(). Because
v9fs_vfs_link() calls v9fs_vfs_mkspecial(..., P9_DMLINK, ...) -> v9fs_create(),
and v9fs_create() skips calling d_instantiate() when P9_DMLINK is set,
v9fs_vfs_link() returns 0 while leaving newdentry->d_inode NULL.
ovl_create_real() then sees err == 0 with !newdentry->d_inode and triggers
WARN_ON(!newdentry->d_inode) at fs/overlayfs/dir.c:218.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=5fd970d204dd5e944326

AI patch candidate, your feedback is welcome:
9p: instantiate target dentry in v9fs_vfs_link()
https://lore.kernel.org/all/51afa3ac-24c3-43a0-9ed4-1993635fe9c6@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+5fd970d204dd5e944326@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: e803c82dcdd1 ("ovl: fix whiteout creation in casefolded directories")

overlayfs: ...falling back to uuid=null.
overlayfs: NFS export requires "index=on", falling back to nfs_export=off.
------------[ cut here ]------------
!newdentry->d_inode
WARNING: fs/overlayfs/dir.c:218 at ovl_create_real+0x97a/0xbd0 fs/overlayfs/dir.c:218, CPU#0: syz-executor367/6113
Modules linked in:
CPU: 0 UID: 0 PID: 6113 Comm: syz-executor367 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:ovl_create_real+0x97a/0xbd0 fs/overlayfs/dir.c:218
Code: 52 53 fe 4c 89 e5 e9 6b fb ff ff e8 b0 43 ce fe e9 b3 f8 ff ff 66 3d 00 c0 0f 85 00 f9 ff ff e9 4d fe ff ff e8 17 52 53 fe 90 <0f> 0b 90 48 c7 c5 fb ff ff ff e9 f6 f8 ff ff e8 02 52 53 fe 48 89
RSP: 0018:ffffc90003aef9f8 EFLAGS: 00010293
RAX: 0000000000000000 RBX: ffff88803ed92000 RCX: 0000000000000000
RDX: ffff8880282acb00 RSI: ffffffff83bb7ae9 RDI: 0000000000000005
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: ffff88804535a41f R11: 0000000000000001 R12: ffff88803ed34b60
R13: ffff88805668bc00 R14: ffff88803ed92068 R15: ffff88803ed92b60
FS:  000055557120d400(0000) GS:ffff8880d4451000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f4490000020 CR3: 0000000026fb9000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 ovl_create_temp+0x23b/0x2f0 fs/overlayfs/dir.c:270
 ovl_whiteout+0x15d/0x290 fs/overlayfs/dir.c:99
 ovl_cleanup_and_whiteout+0x102/0x560 fs/overlayfs/dir.c:126
 ovl_remove_and_whiteout fs/overlayfs/dir.c:856 [inline]
 ovl_do_remove+0xcae/0x1380 fs/overlayfs/dir.c:973
 vfs_unlink+0x2f0/0xc60 fs/namei.c:5667
 filename_unlinkat+0x408/0x770 fs/namei.c:5737
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink fs/namei.c:5769 [inline]
 __x64_sys_unlink+0x46/0x70 fs/namei.c:5769
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f4496d415e7
Code: 00 00 90 48 83 ec 10 48 63 ff 45 31 c9 45 31 c0 6a 00 31 c9 e8 3a 08 02 00 48 83 c4 18 c3 0f 1f 44 00 00 b8 57 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 01 c3 48 c7 c2 d0 ff ff ff f7 d8 64 89 02 b8
RSP: 002b:00007ffdc2127948 EFLAGS: 00000206 ORIG_RAX: 0000000000000057
RAX: ffffffffffffffda RBX: 00007f4496daa099 RCX: 00007f4496d415e7
RDX: 0000000000000001 RSI: 0000000000000000 RDI: 00007f4496daa108
RBP: 00007f4496daa090 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000206 R12: 00007ffdc2127960
R13: 0000000000000002 R14: 00007f4496dd85a0 R15: 0000000000000002
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
