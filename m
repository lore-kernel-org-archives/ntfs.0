Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840841;
	b=1J1S7+3CabGQApserJPt9zV1TaabhNUkCNmX/KqiTQ8OlzUX8qM0Hv0E30PkcqHFVbgV
	 J4SbjU68ujkku/Gpk3sA1K82Tlizrf/7E2bgD4QzuuveXgH26DTYJKmHMiBdVhIkrVFb7
	 VfWBmBLJh0hA+ryU0AXFBnlRP0lLAlp1X5QO5LkrzHEiuPLwONTXW2VAPW4X9yenu32MZ
	 nJmRw66PtLWNk0jGZW23oXRkQ5U8KjBNn1P8WzS+grM0Jmjonu/3Q2TzX0YDbgPzzWv5z
	 HEvhXGFhZa4GUSaaz24u1zJXLDNrav3tRpLhs0Emvj0ktEk1tZubDgvIINzfoVmKShA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840841;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=6AMC6S5dGQ7WnhLpJ7y0FcIyT0PtuoitUP0jmVuVdL0=;
	b=GpXEnByZF+IgBn1rcuFnk5WNphttZUPeawcBRMPyOxf45GVthQ/X/cUuiDZeLkyX+n8i
	 Zb5YOO8JtmZecQXaYXZpJjCKJ6ayXgkOPxL4zh0LM+QyTBJjqwTfiNmmnav4oPdkIhhHo
	 7Q6kemHKwcnjpydoNlnuGsEtHyOxphVT90PWx317ui1VOG07kVDlXKAaeBZxLF6KLirqT
	 tCnS+Apxl6Xwn/8QstyYtcHyhyQ9nIh7MQCZph1F9Qo2nVlPSego/YNyDP79y7Z6Tip6V
	 jLh7fS4xsftoZOXfG0/qI27km9T6ytN75vF6fSHfvyXBqphyxcHasdC7EUIZ8Rr/ytg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUxTBlpd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80219606A334
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 08:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUxTBlpd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840841;
	b=fN7e06Jg+cH5Hnfa+9djrG3w2IgvvjMUp6PK1tFyxFyHMQ61Q/DTAM/P/aA502brv75+
	 mm7T+N/ay44enpRPrUte6ge7S0VP+dGH8YMQyLa+Wqg6WnQ9Bx1rFcl0WCmooo7HP5Xhn
	 Z/H6kbucr+GQofOSqb9EcPP/VanDBtdgGrAcqqtezM1uAUQQAddbvjgWw4PgPQOEMy1PM
	 VRp+tWs7Bvgaii1CQUO7HR9tTrvWQbS/L2VTuXhOhvv6u0PNXvc0WOaugzgMMOV7qdTCE
	 iWd0L2pF99nma2KI6wOl8Obby9K548cZtjrLy39j8f6VZ4e2Nv3WFTn4wiey+jyv9GA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840841;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6AMC6S5dGQ7WnhLpJ7y0FcIyT0PtuoitUP0jmVuVdL0=;
	b=YU9NTEe4do+jORQEHjK1dteQt7nC0zhAhn3rwkvt9sD4TCd/QA95JIsBF2/msBttSaPT
	 Mgqeo94OYmuQv4Wy2ZjImXb8c2rLiWvRgI0M6p/Qkn/HFKRii80HcS6ray7D5OhkAspB4
	 X4hVuT1IBtTqDM3YM5e74jHpFmlns8+GyZI3e6k9aVQrNKYnUQUl4oVyFygL8Y+pz+a4B
	 gKnB7prWYo7OdhF12gsu9DerJbz1tMXX6UwWNK21bWGynG2oEuIyQM+VkoeRVWpFTKmCz
	 Fl7D58eo5O+AVo6aEBoibkBcMUX6LiMYJWmlAGcXUnb4OQkh4kzVc7furn0uN17BhrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6EF931F000DB;
	Mon, 21 Dec 2026 08:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840841;
	bh=6AMC6S5dGQ7WnhLpJ7y0FcIyT0PtuoitUP0jmVuVdL0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RUxTBlpdbWSvtGbq5fVy+RZOmuF+AFbOuRA9MNT0f4zWX7Qsb4vnQMwjTRIS1CAvx
	 lVegOLAGfi0yK1sj+1kKZAXWiv4njDhawtskeUVUpCbFjFrV9+VPU/fbvvFiaF60km
	 MA0Skmbvcv5eHceCe14yfZnMVuzpmPcRBpoKDvdlxw92EPX58iE79UUef+XA1TBhCE
	 dLHsmb/8W9yJf5kD+Z/tJcLgO7I02GWmAX9n1BwLDVZ903fCtzZz63bxNiouuV5+VP
	 9+kSqNWnjqzcjtzJFsMJP70HFx1vkEe+EoFfhZ+kKzwdEyZxU5xzEOD9rqpt4DuPfD
	 WBIJ6fiA73e6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E883F56083;
	Mon, 21 Dec 2026 08:13:58 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v4 0/5] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Date: Mon, 21 Dec 2026 09:13:56 +0100
Message-Id: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43O3WoDIRAF4FcJXnda/zaruep7hFy4OnYtjQa1S
 0rYd69uKYRCSy/PYebj3EjBHLCQw+5GMi6hhBRbkA87YmcTXxCCa5lwyveMUwWx+gJnrMaZasC
 nt5AgptZR6plmwyBGOZD2fsnow3Wjj6evXN6nV7S1e/1iMgVhyibauVddftr4iNfaD+ZQasof2
 7iFdeh7h/59x8KAgdbaSuH20tnx+ZJTTfHxjKTvWPgdxNkfEAcK1ihu+DgY68VPSPwXEg2Sk1G
 OKmsVuntoXddPU43QyoUBAAA=
X-Change-ID: 20261208-ntfs-metadata-folio-nofs-00f191553745
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2119;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=KPRTStt8yOikv7zJmqoUwLgv4mreHNtsLmK02uxyEOM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN+0d9eue2Pb/zz5JjtV/tfIcNuQs03cXKFygtP6Rzk
 CnpdrFLRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACYymZ+R4co75vOf9b2+WXvO
 +G+/kqkipvJ9cVQR2zev3JPX+Fj3STEy3FvwpsHvsbevY9i+isdLOi8aJWb7nl7YK7gidJLmRL1
 yDgA=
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

Please do not apply v3. Its patch 5 cuts large directories short
for callers such as ksmbd.

The series applies to ntfs-next 2b1076d0909. The linux-ntfs tests [1]
show no regression.

[1] https://github.com/xerrni/linux-ntfs

---
Changes in v4:
- Patch 5: read on until dir_emit() stops or the directory ends.
  In v3 a caller that calls iterate_dir() only once saw
  342 of 3002 names.
- Patch 5: copy only names that readdir shows, read ahead once per call,
  and look up the d_type of a reparse point without the mrec_lock.
- Patch 4: record the position of the entry that the lookup stopped at.
- Patches 1 to 3: no code changes.
- Shorter commit messages.
- Link to v3: https://patch.msgid.link/20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me

---
Ernest Borowski (5):
      ntfs: keep metadata folio reads out of filesystem reclaim
      ntfs: keep attribute writes out of filesystem reclaim
      ntfs: keep readdir out of filesystem reclaim
      ntfs: do not end readdir early when the next entry was deleted
      ntfs: do not hold mrec_lock while readdir copies names to user space

 fs/ntfs/aops.c  |  44 +++++--
 fs/ntfs/dir.c   | 374 +++++++++++++++++++++++++++++++++++---------------------
 fs/ntfs/index.c |   1 +
 fs/ntfs/inode.c |  32 ++++-
 4 files changed, 300 insertions(+), 151 deletions(-)
---
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
change-id: 20261208-ntfs-metadata-folio-nofs-00f191553745

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


