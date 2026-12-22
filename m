Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957441;
	b=AF4FSiBrCTtP18kwsiDFVJ/t5M84I4z98YmG20Nl5zHpAu1hlqJbEBMOEf6QzlIS4MaA
	 86JYFpRope9wGZbFx1hTrsaf8CvVft11nmT+i25HBIoMfGHZ+WN9nf7rT7lWIZ9LiC9np
	 q6voWrfKPMOek/ShUitBSm5M2hq8PDW1r95bgk/lc0U/dNfOREWGuZJsmsJ2BngNyPnRl
	 /5yBEA32UUlICa3n2qPaGjhNTHBLqdDikvZQW3jlNhg47BQ5hbJfH2qjfhYX1E7R+PUKZ
	 drESfqG1Bhc7lBWo/8l9VUlgFBmKINJ3Zsf/EXsktn0YgWSEoRhg8bQqMIDswWKvmqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957441;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IZt44FpYmu1srCSoVfwzPgPThYh67LGkxfGIMtWoKXw=;
	b=ClLL3j+/kBZoqxawdUSJVESCSxjqjPtQ4HXsOSbrH64zt1+MssJ2flzr/jx4Gvq9cxVA
	 Tm8j2oFTBIOE46bvUMcfI09NQK3eoOG8/mF1nLLjOnZA4M2xXkkASPOufjfXCuNqoOueX
	 6hhgGfYXgMuEsaTP7LfLAtO5aF3DmTifE2xF+d6fRYhd2YTt37ERJCk8IxyqmNRyd/hc3
	 BYMqRlCsNnVgH5pb+SNHszIWr8cuYm/05bQvjWFELje85TpBpRbkggVTxe5S3esWWeAUG
	 fMfN9oJ52NyoVYJ2YYW2SS/14xP1LJ+VOsmMhOqSFpESHkYFpD1MhH9Z56MfyM2sfxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ljXIGWC/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600D8606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 16:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljXIGWC/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957440;
	b=cShrtZsaF4x3bk/t/PqwDyqAZSkEoT7qsbuJsNhpI/QwP7IBz5nyMLNqi/H9VEUvCN5Y
	 K4Z0NW4tjt91/VbRN0VOW5HvjWhXzPbxgYKR+uk6npFRruzq1xN/MfJ1a4+y/9NfULUq0
	 7VRcAAaQW7qrkc+NEZYDz7M/cQYQJU+IAgA08TcJ8liP127jNtrJ+4GLATdcl1lglI8LL
	 Ey4EWrZxFFt4Q9wCRf9jK+41wPeAHlZkoKkUauLnBoNNtFF0I9pmG+S4OsnXY+mKLcP6f
	 EWku43bvVKuBKBabgBK+VK/p6+F3WuyDXriZ5tSb4IRByl5wqxOjwhy4ncrdYtyu/Vg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957440;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IZt44FpYmu1srCSoVfwzPgPThYh67LGkxfGIMtWoKXw=;
	b=GnWifN0JSZBPFW17vy39ufFaOmsoOe4/OQuL0gmkEeXm+IkBSe1tkORaFkxGj6niLDDS
	 HNyMQzCQLLyjKEBEgLIjgScfqwMsyH+5zM46gz4RtH8NUMjVLttZw8Sfsz6MdxnKL0avw
	 tuLd6ddRyEIsz33FFQnpVmPxLb+lAzuZ1reLzYfqeRaLsL9v5W5TEgsfFc8M/izkanYNI
	 mq/0mJ/rg776/b2QyBUoU3kR1UMcm1S55EFQg/puWfasN+p3NIhEHwij8rgSdg3moqs5M
	 o7HxsfR6x/s9msZNSE4n6crydY5V2x02APURIQX/Sz4XRJNXIzZwdkK7vPpcmnYq1Ew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 75B021F000D9;
	Tue, 22 Dec 2026 16:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957440;
	bh=IZt44FpYmu1srCSoVfwzPgPThYh67LGkxfGIMtWoKXw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ljXIGWC/UDz9kVktlwGDk1GhVfPlMjNeY1nxX2U07P3vUdeYJHW3UgpfC5mOuYsFV
	 JRvrTdnIfSzWsCf9uySFCB2hgS+rg6KY+dQNWh7bm9AOE32gLmW0ffuWOPLIcEPk7z
	 39Btsr4OZoQy9AxvX4savBZ40sDTyP5iQvFI9vOs06pea52Y2b1Yyk/sNF7lplMLFc
	 CCBHqaPsKVEwjHqwEwzZbzC8KVqffgxK5WTqUUVZzg2NfS2UkVgU/o/c3OfY0CxxwC
	 567Ea+1W0owdBDiijKa6G8gWpt9Gd9hexSBHJZ/3DgRXDN+H4uuWQLyf4EFmrAUlqu
	 qZElat/D2G8lw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C7D09568BE;
	Tue, 22 Dec 2026 16:37:19 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v7 0/9] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Date: Tue, 22 Dec 2026 17:37:16 +0100
Message-Id: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43R3WoDIRAF4FcJXtfW3921V32P0otRx8bSaFjtk
 hL23asphbDQkMszjB9H5kwKzhELed6dyYxLLDGnFsaHHXF7SO9Io2+ZCCYGLthEUw2FHrCChwo
 05M+YacptxljghmstR6VJe36cMcTThX59+83ly36gq93rGxYKUjtDcvs+6vLThU94qn1hH0vN8
 /el3MI79NfD/N9j4ZRTY4xT0g/Ku/HlOOea0+MBSe+xiCtI8BuQoIw6mASIUYMLcgvJeyHZIGV
 h8mxybkK/hdS9kGqQNNKMjlmvpN5C+l5IN6hdE8FZa02ALTRcQ+IGNPSvjaj0pK2HwK+hdV1/A
 Ax3khVgAgAA
X-Change-ID: 20261208-ntfs-metadata-folio-nofs-00f191553745
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2448;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=8IVHfyXxAAAskFN+RgdqB6VAg1ItuXIRsw8AOqmCAZk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5bY6y7dfcnz4w3i+DouGwvOJwU8sVx+eojjtnuDlp
 a/vcrR+7ihlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEDn1i+Gf+lPXZ69c7828G
 XgzanSDVM4FHhWG926wP1y87v23/4tvKyDCLP4jb7lGjRrjIRMuZEx7p95y1Nz2xIijAwUb11JN
 OBm4A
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
Changes in v7:
- Patch 5: DOS, hidden and system names take no space in the buffer,
  which cost extra lookups, and the buffer grows only if the caller has
  room for more names.
- Patch 6: do not return an error about an entry that the caller has
  not reached.
- Patch 9: take the index for no larger than the volume, stop on a fatal
  signal, and return the error at the end of the walk instead of losing
  it when the names take more than one call.
- Link to v6: https://patch.msgid.link/20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me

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

 fs/ntfs/aops.c  |  44 ++++--
 fs/ntfs/dir.c   | 417 +++++++++++++++++++++++++++++++++++++++-----------------
 fs/ntfs/index.c |  92 ++++++-------
 fs/ntfs/index.h |   2 +-
 fs/ntfs/inode.c |  32 ++++-
 5 files changed, 403 insertions(+), 184 deletions(-)
---
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
change-id: 20261208-ntfs-metadata-folio-nofs-00f191553745

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


