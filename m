Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181411;
	b=3GlJiVq0wagA+rjWz63DaFtbzWUYQ59OuZFDElzXxIsop9HmolsYKmqUM6yyVZfnJB9Q
	 rkFLR3mkcJH03hjyAdGL2totK4vP+jlCZjNb0wrZ9QAMxAfPPXBEaai9tE/l7wv8sluzV
	 ctN8S+Gvtgg8n058ju3L49pYQpca7rPQBTMTiAzNMqXNdoSr5xFVxiyy4PXSbDikawsal
	 YOEq8p7CFEYT+RHkzJxfVJD1NxOHEasRDnfhkoCn0hC7WN5aTFPLwQN3nIYirtmJtkNAU
	 Y4C7n5XzkkVRsfY1kY6FFp8LekPLgjca1gwuUVubkt1HPbaMIikClr7XCPeBjhPU0bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
	b=1BVUAH5cHWUogJ8rLm7Ow9TJSIUj5/1MsEDQ0GDBX9iViBTrht8CmrUWA87QGlpLzxjf
	 uOYYzKiOX9H/keOSRKAObvAPeMiW5ewsE62vSxFo5P57D+WXWJ9zqKmBTWQTmbdrTiVf5
	 KDAtH2swgXRAKKE05dSJyrVJuwmyL/Ho0Zpd53FA7aGbpuRO/WfBmjCACywqsBgqGDsbw
	 vuJNyN2IDFs0DIGOWUfhzOp6fv8Sod+H1Q7h2U5otfToiUexTm6uoUCVpikMjpSt3arWD
	 tqneHrmbONrBeLWco0+/0EA87cvI1Qd53L5drJK19TeI11AeihE0r9THKZrgW1/aorA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKy6hzPR;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A4F606A331
	for <v9fs@lists.linux.dev>; Wed,  2 Dec 2026 03:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A4F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKy6hzPR
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so63867635e9.2
        for <v9fs@lists.linux.dev>; Tue, 01 Dec 2026 19:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181410; x=1796786210; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
        b=kKy6hzPR/XHR08R8RkSQedxH1ZYrpeKvl2UhZpWbbINC/LscBwgLMmfxvsM4WWiCIV
         e107DkQ2SzFw/6x8spDUiq7LIb0YhE/5Fjf66C5FbylMfO5ErOqNZn4FO97rIHj82AuB
         iU0yZTT4MURIhjhJwwfYsEqqQR3+x5gIY4uqnsrdffltr4b+OD8ym8+ylrAsguZeQ8+g
         iyAMxFPamm1WNk2KI5u8VnFxxFE/NR1NyGv4EjNMGmldssz/NzFjAaSUJtYmJ+mkCgbu
         kHj8CO0RhHOkEMcnEh5Y8lcrSduflRVYGeQecsDg2YVItyJeilIQOX7LRd8lV3J8gT+V
         Bsdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181410; x=1796786210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
        b=oXP80NUAUbiNibYY8W/Rvl/gQ4R1UNdPDH81XWoeQUGzpILodPS3WGQWD3bvKYiCHP
         7eZm7MGFJmGRYopO1MV0+DHQuAQCleaMuntKaKPvj8iK9MWS6YCeRF/krqVa2ABx8H5D
         6e191AcGPLTXAnvTgJRb7TDesGuiYyElWZee/Ywe1aAhlb6SxTX9pKSSDMMlm2tl02Xg
         Og0UFmc5LvLEnGRht+pVoXuqC9Z65dO1/AKMiNW5FpkyM2agTIBJvjJvMIXvh9g++qQh
         +P1Mu6tVkYe2R6+K2MvcXouv9EMfa5vK4cTwDJRmD3+MVTjMDoG5zpKFE3ZnteTj9bl9
         y/ig==
X-Forwarded-Encrypted: i=1; AL+hErFmvgZXvfBHEQvJkyZr6mEAdscECS/0nlOrLfmFtPxwWg/1rB+blJf2c4ZOpkJraHe+uqIz@lists.linux.dev
X-Gm-Message-State: APuU4Z+juzaj19dD5GfUhvjKGPGw7171RndX/1GUjWbHwv30ibyLmja2
	qsgAVRymGmhh7hoOeZuL+9DT+VANO12BLvUbBHQEbQKdZ4HQbPozxQrY
X-Gm-Gg: AZFdTZctC7kgLQDgxJFzPTLS8f7z1BBWh1PMBA4lo3TAOC+X6XM6J91ioS69sgDClpu
	CMsqmDeSFpmOOLbYFOa7gGNiePzjLJmJ9q003WdnoGXaMlFfX1VirYC91D7i/Ub60fbvLpUGzID
	ABAQinVMrLecYDW9ttd305LpB66gNa2G9aqOf+88uLqBTD5CqoaWnbU6HNIktFQW0u6kQ2FxEaP
	jtS3p2aBte+hJNSBWpLnlgkJSF3znqH2Rt8tNCXsigVRrC3lvF2aaeekIp/dG13OG4ItC1Gh/TF
	zaZxCnBBO5M8IEIB5p0SkXnRdCBosT5wGCAGK21K5Bkx3opMwdnOYnIZw2o0UYsB1N7d85v0Sr+
	eEjU37S0JdBXVrGQ8Ga2RdK1zf/iNbFJ06s9mChR+a+yaYcHiltFkkom1kbd1zULYLhgf9hMVY8
	42+4VL1CR7Bb9oZqTFqJQuyteQeX+x5Co+l3sSH7wOPQzDCQ48KMdCe3FzIFccjFlDbmQqa2fCr
	KqlKW9QA8bRLlsaho1X+rO6+VtMScs8Rz5x2431a76kD/i63YpA55mVauPpRcYB6opxLsdD/dwA
	wGxuXxHwwRrV5cn2AVILDXLl3fFPY0QxFPeZ2A==
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr629318895e9.14.1796181409549;
        Tue, 01 Dec 2026 19:16:49 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:49 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	cgroups@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-block@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	linux-mm@kvack.org,
	linux-mtd@lists.infradead.org,
	nvdimm@lists.linux.dev,
	v9fs@lists.linux.dev,
	virtualization@lists.linux.dev
Subject: [RFC PATCH v2 00/13] block/storage: Prepare for boot-time page size selection on arm64
Date: Wed,  2 Dec 2026 03:16:21 +0000
Message-ID: <20261202031647.1690622-1-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Eric Curtin <eric.curtin@docker.com>

This series is part of the boot-time page size selection work for arm64,
posted as RFC [1]. With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=y, PAGE_SIZE,
PAGE_SHIFT and PAGE_MASK are variables chosen at boot with arm64.pagesize=,
so code that needs a compile-time constant (array sizes, struct layouts,
static initialisers, BUILD_BUG_ON(), case labels, #if) has to use the new
PAGE_SIZE_MIN/PAGE_SIZE_MAX limits or a run-time value instead. For fixed
page sizes both limits equal PAGE_SIZE, so behaviour should not change.

The patches here convert block, MD, NVMe, SCSI, ATA, MTD and MMC code. They apply on top of the core series
[1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent
of each other. Patches authored by Ryan Roberts come from his v1 [2],
updated for v7.4-rc5. The full tree is at:
  https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2

Testing: allmodconfig with the option enabled builds cleanly on arm64
with all of these applied, and the defconfig kernel boots to userspace
with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
this series is not otherwise exercised on hardware.

Tool use: these conversions were prepared with an LLM coding assistant
(opencode with Claude Sonnet), driven by build errors and followed by an
automated review pass. I have not hand-audited every patch, so please
review with that in mind and tell me where you would prefer a different
approach for your subsystem.

[1] https://lore.kernel.org/all/20261201015240.1017259-1-ericcurtin17@gmail.com/
[2] https://lore.kernel.org/all/20241014105514.3206191-1-ryan.roberts@arm.com/

Eric Curtin (8):
  scsi: core: Add dma_boundary_page for page-size DMA boundaries
  mtd: mtdswap: Initialise mtdswap_ops with a page size variable
  mmc: mmc_test: Allocate the scratch buffer with the test buffer
  md: Remove compile-time PAGE_SIZE use in md, dm and bcache
  zram: Remove PAGE_SIZE use in preprocessor conditionals
  xen/blkback: Size indirect_pages for the largest page size
  null_blk: Size the nullb_page bitmap for PAGE_SIZE_MAX
  drbd: Use PAGE_SHIFT_MIN in preprocessor checks

Ryan Roberts (5):
  nvme: Check the DSM range buffer against PAGE_SIZE_MIN
  dm: Initialise swap_bios from the runtime PAGE_SIZE
  virtio: Handle boot-time PAGE_SIZE in balloon, blk and 9p transport
  ata: sata_sil24: Use flexible arrays for the command block SGEs
  mm: Use PAGE_SIZE_MIN/MAX where a compile-time constant is required

