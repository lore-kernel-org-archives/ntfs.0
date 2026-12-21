Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797882710;
	b=UkxIsx//u40F+FwANGzzGYeArIGRpi+3LLudRnPhg9Ed3leiTFAWk2grnynoXpSlYM1R
	 44tj60XWbYDRnbQFOtVpvR4ZzS7TWkypX7x2WEWGCF8ngwAaFjtvqheSjzTeOKxCo0l4Y
	 iEVVSfpx5QT2dlHuUxLfX8Mo0ojWyIxB6o9tqtddcuoNMvDosYO0zR7nsBi9QTd+FOAtM
	 WrdwmBJkoYM+PyQ7GmlBYyjqkw7QniDCMJc1Bwr9Nx+PTm828JgBeIeDs4HqYf3NBgZCU
	 OGQavu1Z3dBkYiye2q0zfmbxIgBSF2wHaPHnCwpf3iDnfJx8GJY5eqzDlSxcaUnyYZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882710;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=fTAhDlhAeVvARlFfLuQy1ApJrQUVoMnABNcix+sevMU=;
	b=WBiJr8u+UBPojGGfRKTGimSna1ToWZWrTbsVYg2A6YxjdDSGuDq7YMGJHlcXuvQP2NPN
	 pOChJ/00BPzTwyYzSeYDuUFHAqnNpegJ2fNTBk5aFI2xqoqaEOFopBTFFUPDg/DUuEY5+
	 tP4CSd+RNE0SXn1qLtY5idJqfsZEy0aHIa49XBqa0X0+kN44AwPcuyN1Wpaeywf8FVQTr
	 8Lvam7OUKzs3rswI2kG70Ymt+CV9z6UUOi7kKPsEEA2J0aV/b2hQX8TL8xZpxOKgV9v3k
	 CHySBXo/q1B04abs6XAN4KFtYi3U/hL11TJBJR5LDg9u22eKOZGclVTwAWUqHIUlzvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfPFYvRM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4346D606A333
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 19:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfPFYvRM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797882709;
	b=N2sJmfT0ceJatH9wCWNtJk9YXBpRBuA5s2lCoGGf6xxynpmbqsM7wINm73FuXUGVaNPo
	 tsjec+7GuhXhVBdgojnC0Op0QcF5q0Fhu2lxH2pr9hySq5hII3/GpCtTTT2zHiL41lWx8
	 tI4C4WhVCM5p4n8VJZTA+HXV1eGa12SIK/fwSHrJO4b3FYyx/PdK8e6AuNK8OgB8Yqy9H
	 YdLsukSU+umI1h+GJ7D/AaIaT/Sp0eR9Zs8j0PJ9+Hoq/KqMsL0ciQGcPxieDm05gzNSW
	 C40yYIkDuTZAFiVKfOASIkHKb6q63iGwRCtgbLE3Su1YqSjI7VpDvHlz05Z9Buw+UOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797882709;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fTAhDlhAeVvARlFfLuQy1ApJrQUVoMnABNcix+sevMU=;
	b=tjSL2NUWNXbOJMKYdG7x+BGZuY34Pg8X+PihB806KDwdvPhPAxzyVQDRClzQdK5VEoqd
	 cMu1Kg+EZC6OD/fXrh5y0nSjjFDn72T3PthIyEgXke38ytGiM8T1dVi0VpgLm4+VPdHqn
	 l3Xn2OAPZhnJ+9XJiyxnJUmNp0jMtEekwlfOKKqtEk77PZU2Reqro86NPkcn7MiYoIsaa
	 OYRKWomiw6myJ0437luUBzmKwU3AcvDD7pGoDnMM7XQr4zaKOD0kOEMgbfSfej/4WxKwN
	 DGyUFVSRB6R644LKYDbA31QeEjE+mEUyEvEUIr62aAVnylUnSlGyZGg0Lxd5z932fsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 604551F000D9;
	Mon, 21 Dec 2026 19:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882709;
	bh=fTAhDlhAeVvARlFfLuQy1ApJrQUVoMnABNcix+sevMU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XfPFYvRM9XvIxS7GgGOE2MJt4WC+aSY/O6Vh7eo3rauWdigZ/QS7FbTjv0EO8wuDx
	 KHlt+CGsL/ulgouRioqExf0VhyFwmo0cxnAabQ8rZ8HPMdMfWteqVxfufp3sCmjhiT
	 re7q+untSDphNFTDH1laMrMEfgjj4YuhzkHxZIeQlVF6Q0fslh7nhhFQpaxcPiac0d
	 36BG2mchkhMnOqVBRjS9iLn+0uU0RYT5xtUAehxrSKzVZ/K6XbVY4tKtRExZg9V9lC
	 RB7SWztEtAoWF3DSRfIP0eLSTqp3MApL0digFTNDMZ2YEaeUdUDSHA9ObernS1McdU
	 kSaNKhuAcTFlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B68EC56428;
	Mon, 21 Dec 2026 19:51:48 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v5 0/5] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Date: Mon, 21 Dec 2026 20:51:46 +0100
Message-Id: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OzUoDMRQF4FcpWRvNbyfpyvcQF/m5cSI2KUkcK
 mXe3WREKAWly3O49+NcUIUSoaLD7oIKLLHGnHqQDzvkZpPeAEffM2KE7SkjCqcWKj5CM940g0P
 +iBmn3DtCAtVUSj4Jifr7qUCI541+ef3J9dO+g2vDGxfWVMC2mOTmUQ35aeMTnNs4mGNtuXxt4
 xY6oN8d+u8dC8UUa62d4H4vvJueTyW3nB6PgMaOhV1BjP4DMUywM4oZNknjAr+F+L0Q75CwRnm
 inFPgbyFxLyQ6xDXXkyPWCy6voXVdvwHz4A/ozgEAAA==
X-Change-ID: 20261208-ntfs-metadata-folio-nofs-00f191553745
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2036;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=NVIOv/UQ2tAogcOC1CFJuM+GaYR9wSO+I6X3kdeRHDY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzN5uDodWw/2608tt+fc9qpk3PzKeXLTpcTPHmC91nYh
 +1+tzSso5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABM58ZnhDyeD65lnr6UY/fcm
 H23cdlxlv7vgId+f/jdtHWPT8j5NnsLwT0/0akCAWcvDGfM/Jd4T3PLcPmPBvV85c8VTXH9N8rY
 8wgEA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Reclaim takes the mrec_lock of an inode that it evicts with a dirty mft
record, so an allocation under an mrec_lock must not enter filesystem
reclaim. Patches 1 to 3 fix the paths that did: metadata folio reads,
attribute writes and readdir. A debug hook in fs_reclaim_acquire() finds
no other path with the series applied.

Patches 4 and 5 fix two more bugs in ntfs_readdir(). It skips names when
the next entry is deleted between two getdents64() calls, and it can
deadlock with fsync() when the user buffer is a mapping of a file
in the same directory.

The series applies to ntfs-next 2b1076d0909. The linux-ntfs tests [1]
show no regression.

[1] https://github.com/xerrni/linux-ntfs

---
Changes in v5:
- Patch 5: end the listing when a damaged index is not sorted. In v4 one
  getdents64() call could return the same names again and again.
- Patch 5: read only 8 KiB of names first for callers that do not say
  how much they read, such as nfsd, and do not read on when the user
  buffer is exactly full.
- Patch 5: copy the header of the key and its name separately,
  for FORTIFY_SOURCE with clang.
- Patches 1 to 4: no changes.
- Link to v4: https://patch.msgid.link/20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me

---
Ernest Borowski (5):
      ntfs: keep metadata folio reads out of filesystem reclaim
      ntfs: keep attribute writes out of filesystem reclaim
      ntfs: keep readdir out of filesystem reclaim
      ntfs: do not end readdir early when the next entry was deleted
      ntfs: do not hold mrec_lock while readdir copies names to user space

 fs/ntfs/aops.c  |  44 +++++--
 fs/ntfs/dir.c   | 399 +++++++++++++++++++++++++++++++++++++-------------------
 fs/ntfs/index.c |   1 +
 fs/ntfs/inode.c |  32 ++++-
 4 files changed, 325 insertions(+), 151 deletions(-)
---
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
change-id: 20261208-ntfs-metadata-folio-nofs-00f191553745

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


