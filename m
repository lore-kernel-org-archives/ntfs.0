Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248483;
	b=ivRm6TdBAfUKLjG0lKmZuXFXu1Qa8sh6x7Gp8cFImhn95S/obyHAA3WDQfb32Oxd3Dq6
	 DUeeN3kSxuXZiUaTfl1kyHZy5/TMOr7wWn4E3iIIcQHvD9xJ0VLhRhN0UjojnatvUFv3l
	 PYJNylQ92dwuuOlE2dJqkdP/FV1/8QK7RKr6egxvaHdjw5VuHskWe+/olQNpMdf0Jyy/k
	 0v2IW6o/HPIs21uzw76lR36S+FZCI07f/ChWghxCootgOK84JRrO2QFatqKAQ6xDHe7Jn
	 Ym0+8Fe7vqZaIaDdQquOmtNk02Jkie8qDDM7dqGBnBTh5m9O/3kDQKHQ1LmrPBRbB2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dTktzK+/89hWuiGz0KCJZyfoeRHNN420Otm5sYHG4P8=;
	b=PAPMvK894sBROcmHN4mtwDZBv3w7zkH/Ldm6f4QrleLWlR35HbFtncGCbNr4dVGvY1M/
	 2j9BHLeE4WjqztwUub5ppqE/800gCkzbSXgyM5JsBmizDC3tR6po2CXclJ7vPvgnpAKdN
	 Uf8GtSUpBH9SDDlEcb5xmwwZqVHpP+2ZO3GxzpgnzkzMXgMEJq/sDTrALUXULA7OKYBhm
	 hosWPf9IgfzIaum33FMhIO8eTP2Tral5pqH0hCdwJlBeLt+KixZj/l+tHWdvjqdY2n9J8
	 Ll+L44eK46ssnlnA54xUAo82VhyLA/ThTydSFDWuob/ia8Hg9i1fuihSANqqjq7I3ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSONR848;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D15D606A322
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 21:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D15D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSONR848
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so80985905e9.1
        for <ntfs@lists.linux.dev>; Wed, 02 Dec 2026 13:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248481; x=1796853281; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dTktzK+/89hWuiGz0KCJZyfoeRHNN420Otm5sYHG4P8=;
        b=pSONR848aWT6LqR3gP6GSGz6gB2RXFvj0qjdKzCh4KEjyWYQjcvJRd1jMoTihUDwfG
         I5cpPZKl+as5sJN2hRZu3hbOKsYhfIDr0Pdvwa0Q8aHWIk/a63qJxiURhZw3e4SzKi78
         IjICiaZfyrTlQZyluPiGQQfFiUsNOY01BPIORyEd4nTOO7hJyryhspc2ZyhP7tcCcRFg
         ltBjB+nc0dFgmgcP40QgrNesBQqfTQ/Mi4hIf2zPwVqcacykPR69nN3EuGuqmirMtjMk
         BYRaIgAEJpKiL4NyyRAl0thpGEhXMtoOfXp14pT2sV8CcmQ2cDHbYEtiil9eDg7fNstF
         gAuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248481; x=1796853281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTktzK+/89hWuiGz0KCJZyfoeRHNN420Otm5sYHG4P8=;
        b=XpIs3Ur3HkjWLIxfpBxxEkAyP/Wl/ugGnFweXQEnT9BExuKhENxgu8rBlQ1NXqaeJ4
         FhyyfQzSsDqROKR/EW5ncVvyY/L5P/cT+GLJ5VEIbv7JowJu9nWQCJGPJqJykqXgoN0r
         GmF3/psDC1OS88s8HBQW4ocmJxnAfWCCTIimPZuJI2+m8VaLcJDdSrMLFZQJSiOBx1a7
         YGRdsIx2dnmoPPXJlpHVpq/JDp87NCr3LsOgY0pbpPNjRnAXeWiCeS4vP0gU+t7iU3PF
         w+llDD6/XPuxHaJ+T7fhJQTu67XUKMKishmPGvvaICIPg3Pa3KffXZSGy037TfVBEY9j
         MMRw==
X-Forwarded-Encrypted: i=1; AL+hErFli+1OpLcNxFKVfK5sjQAeT/Jzw1S0A5M+Z5k8oEaWdxm3iRhAH+XOWvzueOuMcWwATYVw@lists.linux.dev
X-Gm-Message-State: APuU4Z8nE6DvWhLdxILpRRXGWbGXQnBiCQvHQK7rwb/gcfh0ATF7wddn
	prJFLP9K5uvYy+U10UHqT/K2NCqk2KAyUc/A9S+CRp2SDsTWsfedbbMM
X-Gm-Gg: AZFdTZexQ4T1d3kCkZ6SxaymJxfYAZpam+F4qAMLoxG9ayPiZ57B2sX9o0Fcjj+jx7l
	hm6hz9M2HgOuZoELGBShP6Wk2cngZYPpgguCWiylF6iWQ3UrX9A1Eh2ixuvR8HLe/DuGya20CTo
	SEyHqyTzKG6GFZ9favg+tPBDfiT25kpbCTtIH66R2keQDSLo1xMbwn9Z02yvcKAUchx/0VIqB3p
	nY+TPmV9xyArLXHb1af9zKy8Z7IHbIfKJpDWp5RymEXGrFXpCYj8x99LpY0gInspuT59xZ7fTEZ
	CIR1DTNyCsVHzqydNOagXLn6eFZgmIGwDNmEFq/XaoFa4G3hI1S6gK5a9q0aVYJYOh2qsOfvdhN
	W+SxwF4zXV/RZ+nbtOGZyW2VX/AlwDkNEqYyrpPByJ1OQhs9qKszi9kbzs6FB5ZvO00rfvhVRvs
	M01VLHukm3Z7ekorqwNfy3XiMGO1VXU4CBGHtw6db9xOTud3upjSWYg5q+u8qmVmJPTnD7PHj8n
	U/EnM2Zn3nLI+j4WQ88/jASSXLS+ZLoEERC1BwnVe86Kc4MnV56fLvbtNKcgdPsWVatPZupJPCc
	UBlQGSfWHCl/51c+ScbhD+dB
X-Received: by 2002:a05:600d:4:b0:4bb:abe2:bbd4 with SMTP id 5b1f17b1804b1-4bbabe2bcfdmr400473925e9.19.1796248480844;
        Wed, 02 Dec 2026 13:54:40 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:40 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
Date: Wed,  2 Dec 2026 22:54:20 +0100
Message-ID: <20261202215427.798262-1-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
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

This is a follow up patch series stemmed from [1] and [2], splitting the
_mask change for the fileattr API into its own separate patch series.

The series extends the fileattr API with xflags masks by introducing:
- fa_xflags_{rw,ro}_mask fields to struct file_attr
- fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_masks
  selectors to struct file_kattr
- AT_FILEATTR_MASKS at_flag for file_[gs]etattr()

These masks have the following semantics:
- rw_mask:
  * for filesystems: advertise which xflags they support changing
  * for userspace: specify which xflags it wants to modify
- ro_mask:
  * for filesystems: advertise which xflags they support only reading
  * for userspace: ignored

This allows userspace to not have to do a RMW cycle when using the
file_[gs]etattr() syscalls, avoiding possible race conditions and
simplifying their usage.

The series also introduces the missing FS_XFLAG_PROJID flag so that
programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
FSX_FILEATTR_MASK group of xflags that will be used moving forward for
any new xflag (like the one proposed in [2]).

In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
converted to the new mask API as an example. Old programs will also get
these new flags, which should be fine since xflags were made to be
expandable.

Documentation/filesystems/fileattr.rst explains how this API can be used
by both userspace and filesystems along with the various semantics (it
doesn't go into *too much* detail though, since that would mean writing
the code itself). The rendered page can be found at [4].

The series has been tested with custom xfstests [3] (generic/816-835,
xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
quotas and extent size hints), Btrfs, and F2FS.
Note: these tests were written by gemini and not manually checked,
before sending them upstream (if needed) I'll have to review/rewrite
them manually.

IMPORTANT NOTE: there are quite a few bugs with overlayfs
(generic/832-835 above) when using a masks filesystem, I haven't
investigated them deeply yet since I would first need to understand a
lot more how overlayfs works, but the robot's report is in [5].
A few of them can be fixed with the robot-proposed simple diff at [10],
but I haven't investigated much why it works (as I also don't really
understand well how overlayfs works yet).

To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
antigravity-cli to audit the code, find edge-cases, propose possible
fixes, develop and run the tests above and help with
comments/language/style.

Thanks,
koraynilay

v4 changes:
- add patch 2/7 to shorten internal xflag macro names (FSX_*) and document
  FSX_COMMON / FSX_RDONLY_MASK;
- split ntfs conversion into flags->xflags (5/7) and masks support (6/7);
- add use_masks and get_only_masks selectors to struct file_kattr, and clamp
  FS_IOC_SETFLAGS in fileattr_set_convert() (as discussed in [9]);
- rename fileattr_set_{rmw_to_mask,mask_to_rmw}() to
  fileattr_set_{to,from}_masks();
- reject rw_mask == 0 and clearing value attributes with non-zero values
  with -EINVAL;
- add FSX_FSXATTR_SET_MASK and clamp unmasked new_xflags in
  fileattr_set_from_masks();
- add fileattr_has_invalid_fsx_masks() and use it in ntfs_fileattr_set();
- update docs per v3 review (focus on internals, reference man-pages,
  VER0/VER1 phrasing);
- dropped all Assisted-by tags and add LLM-usage explanation above.

v3 changes:
- refactor the big if/else in vfs_fileattr_set() to a
  fileattr_set_convert() helper and simplify (hopefully?) its code;
- drop fscrypt flags -> xflags patch and just use xflags_to_flags() in
  vfs;
- add FS_XFLAG_COMPR/ENCRYPT in a separate patch instead of in the ntfs
  one ([6]);
- move FILE_ATTR_SIZE_VER* variables from the uapi header to the
  internal header ([7]);
- rename AT_FILE_ATTR_MASKS to AT_FILEATTR_MASKS ([8]);
- change "legacy" references to "rmw" references in both comments and
  helper names ([8]);
- add docs.

v2 changes:
- make fa_xflags_{rw,ro}_mask in struct file_attr __u64;
- add AT_FILE_ATTR_MASKS to opt in to mask semantics instead of needing
  unreliable heuristics on usize and mask values;
- reject intermediate sizes between VER0 and VER1;
- reject non-zero masks on SET without AT_FILE_ATTR_MASKS;
- add patch 2/4 for fscrypt_prepare_setflags;
- add xflags_to_flags() / flags_to_xflags() and
  fileattr_set_{legacy_to_mask,mask_to_legacy}() to translate between
  legacy RMW callers/filesystems and _mask callers/filesystems;
- clamp fa->fsx_xflags to rw_user_mask in file_attr_to_fileattr();
- update fileattr_set_prepare() to validate capabilities and projid
  changes against rw_user_mask / xflags;
- move the rw_mask == 0 early-return no-op from file_setattr() into
  vfs_fileattr_set();
- put FS_XFLAG_COMPR in FS_XFLAG_RDONLY_MASK only (keep FS_XFLAG_ENCRYPT
  in both FS_XFLAG_COMMON and FS_XFLAG_RDONLY_MASK);
- update ntfs_fileattr_set() to apply only bits selected in
  fsx_xflags_rw_mask;

[1]: https://lore.kernel.org/CAOQ4uxg8aVcWyNiFDk8djdn-M3xJcu_7-kRxVq9jjFsbcGp1ew@mail.gmail.com/
[2]: https://lore.kernel.org/CAOQ4uxjVQ9cjV=_jBjQtNg9zCuWUEJT9KNYMKV+1jwBkHen5OA@mail.gmail.com/
[3]: https://github.com/koraynilay/xfstests/tree/patches-in-queue
[4]: https://koraynilay.neocities.org/vfs-masks/fileattr
[5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
[6]: https://lore.kernel.org/CAOQ4uxgJjy3TaORBkMOdef-JvzX2uA5K2sbMDEcLqmpkedsESw@mail.gmail.com/
[7]: https://lore.kernel.org/CAOQ4uxi6oyFj_A9nPbgGeSufGo11L2N=QxLi2DW=ZKy25YQ5Tw@mail.gmail.com/
[8]: https://lore.kernel.org/CAOQ4uxhA+93bo5WseLxe7cAvJHJ8eQodoQHLwh=iToyEVkeXEA@mail.gmail.com/
[9]: https://lore.kernel.org/DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com/
[10]:
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index 92df4f5c071e..8d4753fd2d92 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -747,6 +747,9 @@ int ovl_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		err = ovl_real_fileattr_get(&realpath, fa);
 	ovl_fileattr_prot_flags(inode, fa);
 
+	if (!err && fa->has_masks)
+		fa->get_only_masks = true;
+
 	return err;
 }
 

koraynilay (7):
  fs: use goto out on error in vfs_fileattr_set()
  fs: rename FS_XFLAGS_MASK and shorten other internal macro names
  fs: add xflags masks to fileattr API
  fs: advertise COMPR/ENCRYPT xflags in file_getattr()
  ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
  ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
  docs: add fileattr API documentation

 Documentation/filesystems/fileattr.rst | 469 +++++++++++++++++++++++++
 Documentation/filesystems/index.rst    |   1 +
 Documentation/filesystems/vfs.rst      |  19 +-
 fs/file_attr.c                         | 404 ++++++++++++++++++---
 fs/ntfs/file.c                         |  98 +++---
 fs/overlayfs/copy_up.c                 |   2 +-
 fs/overlayfs/inode.c                   |   2 +-
 include/linux/fileattr.h               |  95 ++++-
 include/uapi/linux/fcntl.h             |   6 +
 include/uapi/linux/fs.h                |  38 +-
 10 files changed, 1010 insertions(+), 124 deletions(-)
 create mode 100644 Documentation/filesystems/fileattr.rst


base-commit: d8d9179592a52044a52591b31b914cfc0edbf36d
-- 
2.56.0

