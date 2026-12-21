Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797811788;
	b=i9WcIHzIbT1BtNm4oDERjUWJsgTVUKXrAcNPbvErKtdF67u3OoVoyiPRrWFTqGiL3A3O
	 996RxhSVYlPN7W4OzZG19LbM4R8wlJWWETHpdQYhyfZs8VpxHdqGmniRGkaiVNkUaW9wA
	 MxAv9mG+dH70STza+keEFQmrcbcQwkmtgu3S6sB4CM9+VlhsfsMhCxVMuFoYTjHTyGOsn
	 ZCEIbAC2Mrr5Qp3AbPGuyCJylle5NxWOZEbpP6C0JB1+kywEiNRCers0hm6lwkVkKEtrU
	 3ZqrvDgAdA4Dxmd8Sdf4WNuplP03IYS7VUquRAMs9GbB7zQwd19dEiRqigsaoi9MhhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811788;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IKnv3EIZCF6pfigCVAynrF4aDdDMElwtsz5DGSrFFxo=;
	b=ua4Cu/uIFcdRhtbJwIvDdCCXtARrRJhqt2myvzI6trdosnCrIz488PKvvXEbQa2T5jpV
	 /XwDjFMms75TFnvQcRLfKuANwFbKmzbR3ggNLAyIoacurj1HVCYgyxcrbOYIVmfm6VwQn
	 sr4IQsbt8xWKU3y21zCf9qkSecAPEh5V5fJoHf4ZanyPo9WcMXT4R6A2vqo567NIqJvlZ
	 xm9k5L/bohA4ZqBPeJLz5F4n4vKOLLizQAW7Qhz/osa2SKD8mXHqkGiMluZPyjmL5L1WK
	 VdRmM1A/9n4++B7o8VLBPgFTLiaIFsOyLcqZwRpSNa8rsptqy2a2pL5HYrTuKXx6Z8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQKgA5ur;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D85606A32F
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 00:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQKgA5ur
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797811787;
	b=ZKncJyLKHSqOg2d51YhSyHJ/IuY273EuT9e/EpDhyzHmPMDW9ZDgnf/jFzLaFHFJkgv0
	 X28y18sr71WhpuBxWaqsV19fgdN8Y9wL3Z6nh2CPD9BVJs81SoXb7svGZnEenN9AZm6Nb
	 vPEokq1GJSrDIUpNLfeA8rBxsliIrTZoCIU8ZRiVeC4H9kCpzXBchPUxyaBksRUdIRRnf
	 yyC6POTvpJJxisjUQboqvi7UkuH8JCUB6N4QBqq+cbxSraEoGdjvOuu9HtnclNZapJSU3
	 UD2UK7RaEvm5/iKdyiWNVX+t/DJgTW+L819Nmc0B7D+EwRNL/CLJCXbq8kysTiPZGHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797811787;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IKnv3EIZCF6pfigCVAynrF4aDdDMElwtsz5DGSrFFxo=;
	b=zMvjdOca9Y0RmNbUhe8e+6V5yQNTcldyhy6MKG9dR51zPhf2UCOLfZViiFuG7oxiPBCM
	 i6cnQ9VuHkOuW3VaYw64WZ4/Xa3nGFt6jC9tw0AxbE2HrezCDwTEYka4KrOM9zdhWTDtv
	 9z7pzlbM/oq0p147wdeN6RJ56N3bk0yk0kCZoHuVmNyQJ+WjBqGq9UlIphp7OaE1itjY6
	 xttWjWgnzpOy0GDJwJGPWaGA0SRASo6H/QND1RINe+iWr3hRz3yh7+RoiJVhFvnAcQqVr
	 sFa1IoJRQpoUytr2W4eOse9RdxajCAss4aoucWWIuxA5ztx2auWDzBeN+sVpk/KXoaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 418F31F000D9;
	Mon, 21 Dec 2026 00:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811787;
	bh=IKnv3EIZCF6pfigCVAynrF4aDdDMElwtsz5DGSrFFxo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mQKgA5urz2zGBW32E9T6UTY2L9KNBt/OYjE5n9MCnGAbISxQ/xX+FSRBZ7Z4zujkl
	 j9gK9I64OhH6QqY0e6wlInHNowOsR00Nh8COUQgdYsYD9d0hrmzf0qp8wwSAnxoI/c
	 ovyvKLinYJrBk52e1HznDEa0y6TsMk6dDdW/nzQRjriJT5GQT1QQREKdh3Db30NslD
	 P2aNawncs+jU/om/3tvCn/avORQaA3ss4xjGJ75J5lsdKgNK/gH0PujLq6s6L6fPHy
	 QfQ5/Ouwe/IkK/GyKjg+O/ciCYmfQzPs94zCJJveL90446sjiPw7URSPq+5CX0OaWq
	 18fG/Pno6BCiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9612555E30;
	Mon, 21 Dec 2026 00:09:46 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v2 0/3] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Date: Mon, 21 Dec 2026 01:09:44 +0100
Message-Id: <20261221-ntfs-metadata-folio-nofs-v2-0-ca82a275acf3@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOTQ7CIBhEr9KwFgX6J668h+mCwofFWGgAm5qmd
 xdqXLp8k5mXWVEAbyCgS7EiD7MJxtkE7FAgOQh7B2xUYsQIaygjZ2yjDniEKJSIAmv3NA5blzJ
 CNOW0rsu2qlGaTx60WXb1rftyePUPkDH7cqMXAXDvhZVDjrL5tOstLDEXBhOi8+/93Eyz6PeD/
 /8xU0wx51xWpWoqJdvr5F109jgC6rZt+wAWK4o58wAAAA==
X-Change-ID: 20261208-ntfs-metadata-folio-nofs-00f191553745
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2318;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=m4rrJIiGTasfo+n6F4tE9deyJ0DsbjNiO3dE0JKHoMQ=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNPM+p97VOKh+eOX+9+YVXvZFCqtNjZjAzKmp22SV/f
 8h0NlW+o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABPR+sDw39u5+HZKUGlZotat
 mGVtYXd8Zzf/ZVvJslJSYF9n1orTNxn+Ch3J+zsxZ5qLV8+9zwaN8wpfFFc/5FmtbuxzJDBgr/o
 dZgA=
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

Baolin's other two candidates do not allocate with __GFP_FS under
mrec_lock. ntfs_new_attr_flags() makes only an empty attribute
non-resident, which needs no folio, and ntfs_iget() allocates the inode
with GFP_NOFS and reads metadata through ntfs_read_metadata_folio().

The series applies to ntfs-next 2b1076d0909. On a lockdep kernel
the linux-ntfs reproducers give the same results with it as without it.

[1] https://github.com/xerrni/linux-ntfs

---
Changes in v2:
- Patch 1: no changes, rebased onto ntfs-next 2b1076d0909.
- New patches 2 and 3 for the remaining paths (Baolin Liu).
- Link to v1: https://patch.msgid.link/20261209-ntfs-metadata-folio-nofs-v1-1-999c43d64dc7@proton.me

---
Ernest Borowski (3):
      ntfs: keep metadata folio reads out of filesystem reclaim
      ntfs: keep attribute writes out of filesystem reclaim
      ntfs: keep readdir out of filesystem reclaim

 fs/ntfs/aops.c  | 44 +++++++++++++++++++++++++++++++-------------
 fs/ntfs/dir.c   | 12 ++++++++++++
 fs/ntfs/inode.c | 32 +++++++++++++++++++++++++++++++-
 3 files changed, 74 insertions(+), 14 deletions(-)
---
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
change-id: 20261208-ntfs-metadata-folio-nofs-00f191553745

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


