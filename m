Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944356;
	b=gtf+xSTRONtZKU88DK22szpvwHp/fniWfwXPtnCKXqUTgmzhJ4Jmm1EQGNRwYqJvY5yo
	 h9ji29T6qQ4UVZfKAQiBpp7ZQzFVqnNSf9JJPvz1UQlu0KlylvsLBJfUnonpvm5wlubuF
	 P/je0PDALb5WkeBaS5GVw9iNmplzb7XcWAwr2rvDWhpBCr0/ND79xR8O027e15Jqfc0Cs
	 d0X1lwUOMjU2y9ATEuukpCwY1LY9o7MXakV22NlK1OIsr3d2AO6oyhuscRuyEYBSu9aAj
	 obJQFno8U/CkUJ8dtrcahHfQKThSVarF3fuY2wUMqS5oEZqWZjP0WuKFUixnilUL8Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944356;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ucdaoMXFjTCPnPYRM946DiasnzZA2oBMKDUDdb4vlhg=;
	b=P+iPGIZMK0awd10Jw9boXhRnqesQ/WbV/qOwgrM2hzeuMhETgPuKfVJADMfa+ntaEMX6
	 MgMOewq9UjuSNGRJCubKQ6TS0OaFK0bBWoZ1fj95IoGbSzDvPuauPIJ6iJe3oijNjp0Xh
	 MRKyoo6ACjWs2CwxLR2Qpu2aw+HSZUvu+cLPXr75ny3elSsb9aYhpGI1e0jxoDZ4cJd/6
	 k+9dcSbrgOSdB6kS7Sk23V34+t8BgEqroA8wgL9WSAvIvv94Tj2CVAKSTA4iBilmwlHsu
	 ozypUZPkS1g2BjJ6CA8qZ2WhKAscYuzOEoHT9/JBlkENDiYHCKcvDhhFpGG05w4aKLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJSBW2YX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589B6606A334
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJSBW2YX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944356;
	b=U8+ujdE0FpSagrkOW9NKUeQY3Fn90+4qiLLvmNfgYl29NahnNkvITCzK4HnAk/wsLzIg
	 C5TLG0PfSpHUYY3WYjn5I3DHAiLvX8+D94CX6qYTtbfze4B/fHw2xM6cDDbZ64KfH95wA
	 q2MbnsdNlAQyZZ2zU0KB6iTcwz5d51yAa8IN1PTPgKAx+yXll4f02yG1ovwTxcIY/dq2q
	 HDvwMhKoaX4Npz9V+H8WSDVbaRp3X/LCPXBcSh0w/Z6vQpzXznb1Fz1Oz82BcYd0Sze6v
	 dU4+E2+LouE2ABcczS0wQ3kGQxKIGi1XUrXADMPyUU2OPoKcakgNcO2MDdNhmZoUtVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944356;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ucdaoMXFjTCPnPYRM946DiasnzZA2oBMKDUDdb4vlhg=;
	b=pg67jszgGS87803kPtzX/2v0KNcEBL7imP3ArrnqCeHgmuya39QkQsqe1rSU+riEPyKw
	 chNswcVX/AvgLWlojPUHC/crScO3LiUTX48JRzQD1XdHVQbtVzSTq4mGLMcgkTTX8RxlD
	 zRYKC4TvnJcJctm/UbMsOmQpuHmfMqQxaHzjuKtlKMWLQ6n1+TQ8LClUkE9u9rfOICugD
	 jKORgQi6TFhaSoaU43tjz5q9vmOgTYPQbrDn/r6q1+klfn/Qdhcb0Y/zufcqlw4ZQlWw1
	 BB15C9gBRb8J69gGhKD973V/xx//xYAJHmeaAL+TD7FcOS6RjALQ9rG1cn92OSAz1eg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B8931F000D9;
	Tue, 22 Dec 2026 12:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944355;
	bh=ucdaoMXFjTCPnPYRM946DiasnzZA2oBMKDUDdb4vlhg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XJSBW2YXCg6U3wGaMcmwvPgK5vxMaytyPg/O7NmEfcDhyv00FRxqXRT+zGm6dJA6L
	 NGWQp6dab1ocYzY+DBZgquiazk+4LvlGzE6Ski1sY1GptUW7r+cAB4GprWiQgFmcqR
	 HfUC9mvsl3XhQxGkmU8OUVZGj5K2BihbUgRoqKnso3Nq7+YU3DegzXY6ncN/eZpaAD
	 irzN/Nmip53+zN/KK4IzzqwwlBgeefyqqv/xwY6lZ/d8CAGrxmGPlwj3vTnL+UxrSQ
	 +lEyi5z8GUf9/ar7/PNmW9ITFYUiOr7tTmFbM34K0hfgxR6RDPB6zCfvdMVU2Iy1ih
	 OdnoMub+tRRAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1F86567B7;
	Tue, 22 Dec 2026 12:59:14 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v6 0/9] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Date: Tue, 22 Dec 2026 13:59:11 +0100
Message-Id: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43R20rEMBAG4FdZcm00x7bZK99DvJicbMRNliSWl
 aXvblIRloKyl/8w8/HDXFFxObiCjocrym4JJaTYwvBwQGaG+OZwsC0jRthAGZlwrL7gk6tgoQL
 26SMkHFObEeKpolLyUUjUzs/Z+XDZ6JfXn1w+9bsztXt9Q0NxWGeIZu6jLj9tfHSX2hfmUGrKX
 1u5hXbot4f6u8dCMcVKKSO4HYQ14/M5p5ri48mh3mNhNxCj/0AME2xgYsBGCcbzPcTvhXiDhIb
 JksmYydk9JO6FRIO44mo0RFvB5R6S90KyQe2bDozWWnm4hdZ1/QbwW+HmFwIAAA==
X-Change-ID: 20261208-ntfs-metadata-folio-nofs-00f191553745
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2685;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=4UhC8EGUwhPcsLa+bL4PNDvMH13JGU6e7h6BH9FvTWw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEoWUeZau9q7JU/O1HC2+HjMTv3jusqUZW4vs/ke3V
 vg9c3zQUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIlsn8fI0CbzZPczmyt8FyUq
 OJTSPe8u+X/t65/UbxLm39oLzly+b8Xw33/BoWPS6jtN3/eu+b33q/zfm9POb9iY8t9XPXLLHPd
 PBzkA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Reclaim takes the mrec_lock of an inode that it evicts with a dirty mft
record, so an allocation under an mrec_lock must not enter filesystem
reclaim. Patches 1 to 3 fix the paths that did: metadata folio reads,
attribute writes and readdir. With a check in fs_reclaim_acquire(),
the linux-ntfs tests [1] hit no other path.

Patches 4 to 9 fix ntfs_readdir(). It skips names when the next entry
is deleted between two getdents64() calls, it can deadlock with fsync()
when the user buffer maps a file in the same directory, and it reports
a directory as complete that it cannot read completely, or that has
an empty index block. A damaged index can keep it busy for hours.

The series applies to ntfs-next 2b1076d0909. The linux-ntfs tests [1]
show no regression.

[1] https://github.com/xerrni/linux-ntfs

---
Changes in v6:
- Patch 5: continue after the last name returned instead of from
  the next one. v5 returned the same names of a damaged index on every
  call when the user buffer got full (Baolin), and lost names when
  the allocation of the key failed.
- Patch 5: copy the index entries as they are, so that ntfs_filldir()
  stays the same, and start with an 8 KiB buffer.
- Patch 4: end the listing of an unsorted index there, too.
- New patches 6 and 7: return errors from readdir.
- New patches 8 and 9: empty index blocks, and an index that
  is not a tree. New reproducer for 6 to 9: tests/ntfs_readdir_error.sh.
- Patches 1 to 3: add Baolin's Reviewed-by; one comment in 2.
- Link to v5: https://patch.msgid.link/20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me

---
Ernest Borowski (9):
      ntfs: keep metadata folio reads out of filesystem reclaim
      ntfs: keep attribute writes out of filesystem reclaim
      ntfs: keep readdir out of filesystem reclaim
      ntfs: do not end readdir early when the next entry was deleted
      ntfs: do not hold mrec_lock while readdir copies names to user space
      ntfs: return an error from readdir when the index cannot be read
      ntfs: keep the error when an index block cannot be read
      ntfs: do not end readdir at an empty index block
      ntfs: stop readdir in an index that is not a tree

 fs/ntfs/aops.c  |  44 +++++---
 fs/ntfs/dir.c   | 331 ++++++++++++++++++++++++++++++++++++++------------------
 fs/ntfs/index.c |  92 ++++++++--------
 fs/ntfs/index.h |   2 +-
 fs/ntfs/inode.c |  32 +++++-
 5 files changed, 336 insertions(+), 165 deletions(-)
---
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
change-id: 20261208-ntfs-metadata-folio-nofs-00f191553745

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


