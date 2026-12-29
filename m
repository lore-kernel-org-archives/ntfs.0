Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553557;
	b=kgofZj8qqtML6ubY1sdN84pn2O90nQQAQjyxXc2MoVqjPF8LmX6opKkBIctaSCDLIW36
	 bC34d58SW/ict143H4S2VvTtI5U3Wkc9o50eHnM0yH3Vqe8ihNtPZyOObjOJphXxM254c
	 a3DvEVMJ55crZOHHfxQlhmXgrt1Pe8SjKik6asQAG6xGwhUEv1ScTsFJ2zFAZCWsWd3Ea
	 q+4qTPBtctIJGi2oIxWLvRf4iHCyszywvsbIUNuLpJR7HVGdaVKOzPtG+2aFe1c40+/Og
	 LOYpwbvYL4qawunk/gNrFLEzxUP2MswczeX058CWILHoa5WUsvuWIl3w220Cy+pGg5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eE24Zrwl+Bc0t4EnnKm02tprAyuOlOoXDHvPNIORwSM=;
	b=x+bf/YRZmNqAPeEiRbaZ9Ck4eVxvX0ixDtjGYXC7w6BRmkC95CdnCO7ghrzCCjA8qrsz
	 2ECETDzW7xRz2EYRPmc5eIAlc6rDLIQAEQOPTfnDAMp2XhKCjg8nTohdM874huvXgnIVr
	 QV+ChhXTldxLzLFrcjRnmi4n4yMhjjoYHRdcxb9EbUeC2XEVkMEgjjtwqyZgfrUM7LlLJ
	 USFbqEffIkqoiMTx/yVibTexT2DcvnEfj+oZPMuLmQ8IvmWt2uk53XAzanm+b8pxmoqbd
	 bdeCi9Hp/tltkmbOmQOGqaYI6zu7GhgmpSDWorlYaUfhMkCTUS5SUFWPUCfI/t6kO6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zrY+eN//";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2222606A31F
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 14:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2222606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrY+eN//
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f715bcb8fcso37431945ad.0
        for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 06:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553556; x=1799158356; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eE24Zrwl+Bc0t4EnnKm02tprAyuOlOoXDHvPNIORwSM=;
        b=zrY+eN//7M5nteTxQsLQ8RGoGZgDz/yPD+Bv5vnIkbTG+GsHUH/pz7TJKxJuOeiwT7
         c8WuQasEr0nOuNT/23teRLVjynxkYbLEJOKzNMqFzXS2bZGcjiPssbZy//qDIWQM5WYU
         tGTu6XZJhUFbZY5g2E9hvwCB0nmUVKbbwB0XeyM/Z10gqO9TofPfWYLl/MBfg9qHSEVz
         EplH1bLmheMS+3184dj3dbCRXl1/oa88xyObIcSQJti/M3wVY1Z0DJcPYwlelUeB1wCo
         3gegG/OZ4flSMaUM42nvBpwjkOws2wJ2W30crJL5r7H58qlmIN5s4g+pfrss/6aWumpK
         cLAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553556; x=1799158356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eE24Zrwl+Bc0t4EnnKm02tprAyuOlOoXDHvPNIORwSM=;
        b=m2orl9FyaSzFzvLo3VxvV0cm1my5AZ4bybWwRWy3v2bmGrrOvEUKCS8BUQ954PNzz9
         3V1eoCkalPfkQT8aWuNIVlTltCvX1ACxsJOXV3ZrXoVrYsSwRqfvmpV+iEc/wqrTiac3
         /5Upuqqs6U1eUWiasQH+Son7gIqOdsILSUsXqFTVdt9u60kCHkdFM7MsZfuhd/cRCklY
         3e8gXKrbX8NwngBbtLgKedc1BvSsSxf9RqlONBK4ArUqMaA0MZB3WJCuWDse0zdq3+6b
         enJsDC1CFAjz6NMxL2GLc4MA9agC73Vt9ZIWT2mBuynOeFRMbNQz6d4AdHjEC3ivdJzL
         jibQ==
X-Forwarded-Encrypted: i=1; AL+hErGR55K0oXzFEZgsPshXEJOT71AyfI/2zphIzbEY7HHwsQ6vntVqsZZzcg3UuXFrZ5xeKZ78@lists.linux.dev
X-Gm-Message-State: AB4q+uG4K6wCdTiMRrgISRStCmr5913CJfvPw/U+qPoqimrT7Ac00g8x
	1M7+EEDQFG07cIneAPpBIo77XPLCA9Tpx4AjEpa1Oer4jyb6C31SNFEb
X-Gm-Gg: AZFdTZfEHkXsEZzi5++OWTZO2veUaKC6nZkvzjzfrVHay1HrX3706dlDMyKifVRlWwj
	rggFmkZ4DbU93DG1qqIWnEoz1hB9JW+IhiXAOttK5lqUV3p+pNQAQx1RxjL75knf3QvLz1FR3nj
	EQJZ6NcIbv/TTlr0OcxV62VvphVXEs3OmYsYlJeUzXf5HeuKu9ZO6qzqAB27Pob9xEFcGENzrY1
	Eb52LbjaPFu5Lb0PrkP506WkJ3jpo3dBUrTS5rKGEA3GbIPw4Kdy9uQrXfF71mPSygPpPcOl/t/
	w2bQteT9lU6thFYR92q4+qWYF/KWvG171164P7SUNNGsH/h45Yo+LDKE7uHIX2z6bepW0VxVnmG
	dIPPToqbo0jX3Wz64uUkZJmkTi+rvZHQ8/Jcyfd+t4GAI5enT29z9aHdLKUWowYvbG8AD6p/5s4
	8bNazlvPtGPorb0/s8VLf+KAC9hM/ZuFwml2zEHMVMrNwzbs8XNHCGL47J3pqvoLch8I1Fr5c32
	zmokn3QG7GAmiHLWHR4SqxzSMTNbW6yFSbXgvRd5TTX7gtzDpFyCBaDF8k37yH2oe0rQpNkfAuF
	2357i29lc/JEOD04v3OuQiMrStfKaKRsAPt3iKuoRws3uFDjl3cx0WrgtF3WD26BrT5DmSLHZDo
	OMr3iFFl3AW0t
X-Received: by 2002:a17:902:e80a:b0:2f7:61a8:1092 with SMTP id d9443c01a7336-2f7723345d5mr186745725ad.44.1798553555879;
        Tue, 29 Dec 2026 06:12:35 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm176808625ad.74.2026.12.29.06.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:12:35 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v10 0/2] ntfs: zero up to a page that a shared mapping makes writable
Date: Tue, 29 Dec 2026 22:12:28 +0800
Message-ID: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A write fault through a shared mapping can move the initialized size
over clusters that were never zeroed, exposing old disk contents.  Patch
1 fixes that.  Patch 2 covers a racing O_DIRECT read and a failed
write-back of the zeroes, at the cost of writing them back in the fault.
Patch 1 does not depend on it.

Changes since v9:
- Take the invalidate lock exclusively for a fault into an unallocated
  cluster larger than a page: faults at 64K and 72K of one cluster could
  leave [68K, 72K) unzeroed (Sashiko).
- Rebase, use ntfs_emergency_state().

v9: https://lore.kernel.org/all/20261215072605.3052861-1-zhanxusheng1024@gmail.com/

Tested on ntfs-next 13d932dbc211, 64K clusters, free space prefilled.
Four threads store through a mapping with pwrite() and O_DIRECT reads
mixed in; files with old disk contents after a remount, of 100, in three
runs:

          base        1        1+2
          68-71       0        0-2

What remains needs pwrite(): without it 1+2 gives 0.  With writeback
forced early, pwrite() alone does it on the base (10-18 files) and patch
1 alone shows it too (2-6).  With Ernest's delayed allocation v14 under
the two patches it is 0.

The examples in the changelogs read old data before and zeroes after.
mmap, fsx, insert/collapse range, aio and O_DIRECT tests match the base.
No KASAN or lockdep reports.

Cost:

                                             base    1       1+2
  63 stores 1M apart into a fallocate()d
  64M file                                   16 ms   327 ms  420 ms
  16384 faults into holes, 1 thread          1.5 s   1.6 s
  same, 2 threads                            0.96 s  1.01 s


Zhan Xusheng (2):
  ntfs: zero up to a page that a shared mapping makes writable
  ntfs: write back the zeroes before a fault initializes them

 fs/ntfs/file.c  |  93 +++++++++++++++++++++++++++++++++++++++---
 fs/ntfs/inode.c | 105 ++++++++++++++++++++++++++++++++++++++++++++----
 fs/ntfs/inode.h |   5 ++-
 3 files changed, 188 insertions(+), 15 deletions(-)


base-commit: 13d932dbc21119703cfaaa79a6829880738c23d4
-- 
2.43.0

