Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890408;
	b=ZJW9vrHyT1Eguum5tZMwa5svNTXEolLXfqXnBetKHmbCIJMhWksFpiCuYzYFrn2G6ppX
	 teQYo55i78AW5Ub0ZN4Fip143iDUY1Pp/xjoczjexPFVYbXQFBWRvbUA+UoTCoSuHeMAM
	 5vAQg+l23PXEabvDgZVLm96120HtZATAUid1u8jyckOH461w7OTxTQjFlTqh9+nz9mwKU
	 CpMZz6ZIZfmTUDYk8yXc4BylzbEhg1pvWuigy7lrTVqpDSmUdzXyKgT06ngZPM6rQI1Oq
	 bqYgF95bCsQ/U3ZA7/txx8AaLqSO/GmN0ch0KD5vAaI8nQEfKd+Mbe2T7IQ6JZqMz+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p0fUooxhMvLkxwtcRKqUqvttR44e5AMUaWjyKP3q0JQ=;
	b=X7IJPaB8R+o4HAIwsA8XvgfHxGiL6qvi2GegKxNYFz3padRyJImRUfKhlg8i5LH/wnZj
	 rH9HrgdM7hteDV4lqa78LYQnjWLz45JeZr6wdENfBNWs4Z1en80i+Gy0rTIwGueHEjkY4
	 cEWVu5JtIxB8ItRkXHN69Egx2vW3R4Y64WEAeVzg5No+FGDohONgYQWqzr9yVO/q/xxKf
	 lIQ3BLNOq6guXQqAnHH2lk3hqYC3dMuXlzWCPz/bV/3dJF4M1UeOJtauV0YsumkU4Cwr2
	 eKijb49kYai3mFFmWW5pv+42ccRIKFaBWEa+cSJBZNivBwm4lmmRli+fZDqTz3gRU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w1jKfsO/";
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A66D606A336
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 22:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A66D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1jKfsO/
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71d6627acb3so148222eaf.0
        for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 14:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890407; x=1798495207; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0fUooxhMvLkxwtcRKqUqvttR44e5AMUaWjyKP3q0JQ=;
        b=w1jKfsO/hkK80qAJ36eUNpy7hrqyxs//A8rkZnSDg57n5OvIOvhCq2VdM0wi74TbQf
         o38wC5GwWhfxNhlL73BIXN8tjbjuj89HAxuP1Ibdlv5rcLhyOi75cyzEWb10O0b/eHD7
         XAmO9pb+643218pic0MXp3c3ZDzT5QjED1beBu8Rm1m796B6vwZwYVFMmkNWBMxaAXgv
         /iWqC7kCNL1zDrRSIV1dJbjNXfqFusiV5dVe4bJOklGaAuYtVacJvnyuAKs2pvqWQVj4
         rg6lptrPHbD3Kz5hHKBT0HiTFbu0PY3KHQe7+sMzmkFnHRoS059sGrCsH0jDidD7tAXI
         LmMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890407; x=1798495207;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0fUooxhMvLkxwtcRKqUqvttR44e5AMUaWjyKP3q0JQ=;
        b=0W6UWCMyV2SesPPvPu7w4z4gQb9ZEgfGHdmy2ZCqdbl16CkgB+Z3m96CtebpyZtbFl
         rNj9fbiDDsyIsaaU+PQvOy6wU3rAclbw+te94jom5i4aSNOgEQS+L4kl5CWt44CPI+qY
         sNHOHGnSWO/ZbUUEtQ8PIzsyCiiqnerFkzJrbXjofzOgZMqjALq98NQZEQBdH0YZItvD
         pWjxQEzIGj7s5Pey8SiUlSJS9ahQAozadGy7RSm7F7iAJxvWBb0thaCPH1hMXJnyRFKQ
         SkdbrutTgPYXQUBLVxGuTCAK7TdnuBs6CBSVDyJiQKI2XqU8dNHmQRrhxwXwtBJbs1rF
         Velw==
X-Forwarded-Encrypted: i=1; AL+hErG/6F8Zmrnf5vtVkilUPWOjvj68TY6vWHUQRit5NOZ+1PYI4Mu9lf7y501Jb0jwMTaj/kHT@lists.linux.dev
X-Gm-Message-State: AB4q+uGswFMceOYHYSlSzI9rmrIjWb9i/EaWdj+hpz5MIc4sSUQvM8t2
	Cf1/xA1hHzOuAvNVsebob+VBvEQ3J+ZlDOLpMn6XGOYNJFLoYpgZ+We2
X-Gm-Gg: AZFdTZdkP+fwIKEVArU//I+OiV5A1fF8wPb6sH3PMeMRMK5OQWGpV5FZLenJ0a3KZXQ
	XWBnFCSEpejI+IMQHps+EmmUzlC5p5Nu51nO07Y6968KuMnzxMIJJTJf7YehAcszFW2nS7F18qN
	LdU+1WNNjgKt075CsfOE7kYf34g+lStwgW9ySMLcwATTbLnE8nDkhsYQ5GJZt/JwOv0IJVGcgpj
	S0L4MaTRz2xmwaYVakmAw2rO+ITJoNjU0W63xSpW4fKK+mcE9ohQGBAgF51sK9rXSiCK/kBH3Aj
	TVAMxjz2NwPSQHQi5q7TABL2qvkI5oOO44DVSrh530RasW1shiB6ELj0SD587azlmyL1+aamgR2
	nBoB1l0eh5hIGHUtHzTj0SeLeDaIHugDJxQPHD2CH/G1Q4Z78l8N+8WhbJ+Q9kBuHFpzZjYL/nn
	CDsiFEe49jz0BTXqcythuY+mrtIiZpI5MFhVR0GbeyxzUZQGJ59nI3BE4sTiiyJiR/MfMKW9fwN
	r+7Ke8rifSAVoPvS6q9j2KQKuhU9BVzoPN0czVpKiptfiIqLQeoXr/c5tN8XvWa7wKuLxufEx+w
	Q4byoKc5lhMonr9V2ljCIqmBngg+4OUYt9JQrLQapf1slZa5XA==
X-Received: by 2002:a05:6820:c7cc:b0:725:897d:d89b with SMTP id 006d021491bc7-73ac720cf5emr36374eaf.67.1797890406918;
        Mon, 21 Dec 2026 14:00:06 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098a3e0esm8584609fac.3.2026.12.21.14.00.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:00:05 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2] ntfs: check the new name of a hard link against windows_names
Date: Mon, 21 Dec 2026 14:00:01 -0800
Message-Id: <20261221220001.46608-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

With the mount option windows_names, creating or renaming a file with a
name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
call ntfs_check_bad_windows_name(), so a hard link can still get such a
name.  ntfs_unlink() does call it, so the name cannot be removed again
on that mount:

  # mount -t ntfs -o windows_names /dev/vda /mnt
  # touch /mnt/PRN
  touch: cannot touch '/mnt/PRN': Invalid argument
  # touch /mnt/good
  # ln /mnt/good /mnt/PRN
  # ls /mnt
  PRN
  good
  # rm /mnt/PRN
  rm: cannot remove '/mnt/PRN': Invalid argument

Check the new name in ntfs_link() as well.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v2: leave through the existing "out" label instead of freeing the name
in the new branch, as Namjae Jeon asked. No other change; the tags of
Hyunchul Lee and Baolin Liu are kept.
v1: https://lore.kernel.org/r/20261221012820.74133-1-evanfengff@gmail.com
On ntfs-next (edf49e2d1190). The tests of v1 were run again on v1 and on
v2 (QEMU, arm64): the same output line for line, and no report from a
v2 kernel with KASAN and lockdep.
Not changed here: with windows_names, ntfs_unlink() and ntfs_rmdir()
refuse to remove an existing file or directory that has such a name
(made on a mount without the option, or by another driver).
Found and written with the help of an AI coding assistant.

 fs/ntfs/namei.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
index ca2d3baefcfd..a9fe01fae082 100644
--- a/fs/ntfs/namei.c
+++ b/fs/ntfs/namei.c
@@ -1797,6 +1797,10 @@ static int ntfs_link(struct dentry *old_dentry, struct inode *dir,
 		return -ENOMEM;
 	}
 
+	err = ntfs_check_bad_windows_name(vol, uname, uname_len);
+	if (err)
+		goto out;
+
 	ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
 
 	ihold(vi);

base-commit: edf49e2d1190c50c0a1315cc1fc8171fee415648
-- 
2.39.3 (Apple Git-146)

