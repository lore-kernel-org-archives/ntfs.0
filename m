Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836704;
	b=EZWBMyMeaSF9CkRNjyWCeQTgY117mtRi+CZJqWcgj+UZmnMISF7ZppVjWy4j/VgmtAOt
	 ybVwaW6rBVJVBj5Ur3KgCDYix7+PUOhJzlQOFEZk8ZRm2ZzYLIrrrcLyt6zX6G6qiy3GK
	 gxAo3YIayDxWtWF2TwBW1is982gcSI5cHXXhCRlJR3XyuJyOYc/IAOemO/qbQcg0DhmNV
	 fMnhJilf3kZR/8OH1VpBAn9ODOD+uhfeyPVXTFO2UjxSPFPUrisTXN1UrwChHZSF50hbW
	 o/itnAH/IA8dj7qtGief1KnfCmcfqJGDiLsiVBqrok2a+VzDYLX47QsLRfOaEvJTsnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836704;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=CtyEVKynODPWGMFdKkYE1tKE8F/B57T9Ndx7ommz7qc=;
	b=eVw6MqBCfu1Z55goEY8Fw8e66oyZcw8Bgy0Ca1T0rGybyWYMys9ijOAbA5xfQ1zWAMff
	 tmcYjAF5Fv7EJN0vhgc4bSpSo/rlMqQnVzlhSHUhDw9Qkp0H7I+5lyNynTXBovT6YjWgc
	 nAvgYrsqpKlPaLgRHfPKInmCqGuwvDT2ZJSz+DpZXjSlt149EhBU/YBSpC4iDDlZ4ZiKW
	 HqdaT1uitPaReTQlW6Q0Wy2MAygxwreYj/w4thoX/y6ZKjRh89fORnn2S+TSSSW8jo5mS
	 isqMPU/CsklPzyPCy5NMewT5k2ri5Ju/DhbXduocs6V7PpLB1Xwc6dJTkqVs6HqQiKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mc/bzlKq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF080606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 07:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mc/bzlKq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836704;
	b=knMjME+9T8pYSy4cZF9Qh9bOz1wfe277dOYzeitVE34j5qctsTCjd9MKks3ZTkdsQWvd
	 rQIbfGTVpotajyf9iEK4+KW3yH0XprKhZ93OkuiozElJkRg9VHF80ztik3S6CE/vGilmg
	 K1thOZxiNMFWAELyvojyJPIdM/QFpST0UtM2urPpTvHJnlyclfCtRiOY+mvuJw34n4Mgl
	 XsdKc8j/ogyTdgA+8qTQwEjInPo3toAqrmSfLBS6NOHBLUyqKuZceLzqdEcgFaoscqQBq
	 nSl1GgUj8ZEHr9Dg3GpsfMf5oLfTvqvUJ7YpaM3slowpUMhHyLLr1lzOYAbfghojPfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836704;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CtyEVKynODPWGMFdKkYE1tKE8F/B57T9Ndx7ommz7qc=;
	b=ufPrr2JA7M+N94uG/uqIkO3oMtNhRBqrCAXcfvxH858/hSfn7Zhrx5Uol5Z6w4c8CjDV
	 ArTDylSC0bn2Fx5ClU69OEK1Ccjmg2jPKbmtKGFkFqIT9S1TR6g+FGuXb4x0xuBBFqVr1
	 L9wak4F/lPJOi5kh1rP3wgZWfufkJ2hofXjUp7eiZ6LgiCOMwWxVhzVtmw4RRt91qBzU5
	 qv8fRrzLm7Lyn1pdBESc3FIlHMx21gfUu7ZegMdvzvlut1ebn5s1aJv/a4VfvihrwPMc+
	 szpVY7AGVTZWMBVR5Awr2XwCuU2PI8D4+aaueP9u5TM6bv+/hweU/byLCxEqoknDZ8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF0FD1F000D9;
	Mon, 21 Dec 2026 07:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836704;
	bh=CtyEVKynODPWGMFdKkYE1tKE8F/B57T9Ndx7ommz7qc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mc/bzlKqe7QJ+1TyRe2zYhb8IQw0ptmX5Llx0yJJfKX9RwP3/1HshsnjYb61K+N7a
	 lDrQAKC89Vl7YTnDb6uEekye5pbKG+qWUaKVmfdEwHl5DgvrOYZhomtKSeqatVn73+
	 LdFTtgczlas+eL0e0FoVFLUSNBM/dV8KHFC7Kx744rgsIu4N4s/iv6gPo7VkWBA00v
	 gSWhvJ0d//ygsiCliTCPfqJ3/QmzficJypOlnKfzaWwfRDTFNG1UEZI/vRVs6zTRjs
	 Ptc3WKsW35SHkva5e1oDbuH3EFdRIrZAkdnXuq0G/NUH7czJTg32jI+ue1vTWvLp62
	 mrb0E9eQldxPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5096D55F9A;
	Mon, 21 Dec 2026 07:05:03 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v3 0/5] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Date: Mon, 21 Dec 2026 08:05:01 +0100
Message-Id: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33OQQ7CIBAF0KsY1o4Cba248h7GxZQOFmPBADYa0
 7tbakzc6PL/zLz8J4sULEW2WzxZoMFG690UiuWC6Q7dicC2U2aSy42QfAsumQg9JWwxIRh/sR6
 cnzrOjVCiqoq6rNj0fg1k7H2mD8d3jrfmTDplL180GAmagE53ucryeuYd3VM+6GxMPjzmcYPI0
 GeH+r1jECBAKaXLot2Ura731+CTd6ueWN4xyC9Iij+QBA4atxJlXaE2xTc0juML4bbf/TwBAAA
 =
X-Change-ID: 20261208-ntfs-metadata-folio-nofs-00f191553745
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3227;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=xR78/9aUtLiIm4bdjk2vTcvXKdhW6US45n0bKzPgEyw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN83PPO05svGC2u+PXK9ulQepy39MWFUkYLD7ux/vkJ
 JvjtTMzO0pZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCR0nRGhllJkf84tBRN78rd
 6LFdvqjt0CXrBTM5FTcvntCSr3dD8ATD/7oDG55d8Ardd/RDtF3/TZsp17/fKD3pyOy97vz+uWy
 uR9kA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Reclaim takes an inode's mrec_lock when it evicts an inode whose mft
record is still dirty after a failed write. An allocation that can enter
filesystem reclaim while an mrec_lock is held takes the two
in the opposite order, which lockdep reports as a possible deadlock.
v1 (now patch 1) fixed the metadata folio reads. Baolin Liu found that
with v1 applied, &ni->mrec_lock still depended on fs_reclaim, and named
three candidate paths.

To find every such path, a debug hook in fs_reclaim_acquire() printed
each distinct stack that allocated with __GFP_FS while an mrec_lock
class was held, during the linux-ntfs reproducers [1] and a script
for readdir, create, xattrs, named streams and hard links. With
patch 1 alone it found two paths. Patch 2 fixes index block writes
in create and link, and patch 3 fixes readdir, one of Baolin's
candidates. With the series the hook found none, and after Baolin's
workload /proc/lockdep shows no mrec_lock class that depends
on fs_reclaim.

Patches 4 and 5 are new and fix two more bugs in ntfs_readdir(). Patch 4
is for names that go missing when another process deletes the next one
between two getdents64() calls. Patch 5 is for a deadlock that a nofs
scope cannot prevent. readdir copies the names to the user buffer
with the directory's mrec_lock held, so when that buffer is a mapping
of a file in the same directory, getdents64() and fsync() of the file
can hang.

Baolin's other two candidates do not allocate with __GFP_FS under
mrec_lock. ntfs_new_attr_flags() makes only an empty attribute
non-resident, which needs no folio, and ntfs_iget() allocates the inode
with GFP_NOFS and reads metadata through ntfs_read_metadata_folio().

The series applies to ntfs-next 2b1076d0909. On a lockdep kernel
the other linux-ntfs reproducers give the same results with it
as without it.

[1] https://github.com/xerrni/linux-ntfs

---
Changes in v3:
- New patches 4 and 5. The new test tests/ntfs_readdir_user_buffer.sh
  hangs without patch 5, and misses names without patch 4.
- Patches 2 and 3: added Fixes tags, no code changes.
- Patch 1: no changes.
- Link to v2: https://patch.msgid.link/20261221-ntfs-metadata-folio-nofs-v2-0-ca82a275acf3@proton.me

Changes in v2:
- Patch 1: no changes, rebased onto ntfs-next 2b1076d0909.
- New patches 2 and 3 for the remaining paths (Baolin Liu).
- Link to v1: https://patch.msgid.link/20261209-ntfs-metadata-folio-nofs-v1-1-999c43d64dc7@proton.me

---
Ernest Borowski (5):
      ntfs: keep metadata folio reads out of filesystem reclaim
      ntfs: keep attribute writes out of filesystem reclaim
      ntfs: keep readdir out of filesystem reclaim
      ntfs: do not end readdir early when the next entry was deleted
      ntfs: do not hold mrec_lock while readdir copies names to user space

 fs/ntfs/aops.c  |  44 +++++---
 fs/ntfs/dir.c   | 336 +++++++++++++++++++++++++++++++++++++-------------------
 fs/ntfs/inode.c |  32 +++++-
 3 files changed, 288 insertions(+), 124 deletions(-)
---
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
change-id: 20261208-ntfs-metadata-folio-nofs-00f191553745

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


