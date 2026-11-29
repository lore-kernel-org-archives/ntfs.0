Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920211;
	b=svhRHkZ73phdBXjnLY5N5bCwWpYqfvfKWinjoq/lxHmbmCRux2ybk58wwW4dTaA6uIAm
	 zISVaGFEeFuxI82U1VYoQYiAsZUv395Jf+JSK/DU0tCaeKLh3hB5kyRgrHJdKNBjzkIr6
	 kkZz5fyMd8PE17Z1fc1Ebfm9VBLhcFwC6hEIiZaMTEmQIY92ovdPrGOxfOF2/c+aBkByW
	 3zPhgLAzfWOl9S1JhcMwsXbNDv5KMJ0ik8kPO951Sp0NL4S95h2xPdS1ezzoi84eUplLd
	 p2TTPPqS3c/dF+qiH7wlkAAxyZLFfqkMTPwoaxOx+gsBwwelmpgbWLTyg+oBhhSO26g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3CaNphA2/6V8UNcSalG5w305ta+5iT96FUlJJg+0fBQ=;
	b=YbgFV3P+duH7/sDwoDAt7EA/mRV9OjHd84B1SEt1xb5RDTkBu2BbktFrAYk4ruOwY/iu
	 5+fSgfqczVgQrsZoB+bOuktQsegd1+J9XJIA832mipmP9/Tz1/yDPcyTIv7Y9iMwUSs1q
	 aZFeOvlvKTB9YoJ6LCKl4LrPqwExyY6apJzATEERI0+n/2/lvkqVcnS1xjIymhWK8H6gf
	 y6acdHlOsCWO53jHHFYGHrrMC+plXa5J1WhoyvxHPJSos3F1ENVl+yvf0E0sDf6HNyXo+
	 MdwvRDP7MWU8zN2XFHFxqy1cREerYUklZ9lR+q5zXmKhzZv8nBGl8NUJoATkdK9ZcKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCTOHbAm;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409AF606A329
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 02:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 409AF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCTOHbAm
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492f0a1b685so6714945f8f.0
        for <ntfs@lists.linux.dev>; Sat, 28 Nov 2026 18:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920208; x=1796525008; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3CaNphA2/6V8UNcSalG5w305ta+5iT96FUlJJg+0fBQ=;
        b=eCTOHbAm8erEjeiSofiTmBLCN4Vw2azmYCT03cUd838e3XA6gbZgdbBmmBsgqf/pCs
         STn8K5LA3adZr93GMkfllhMAp7K9glISZduvpF4n9+oiIcSXSsvgONgOKgfTgkK1LKkX
         +RYp8lk/lvIXeNplTUBzU3rwbRW2do9brXpEx9zTzLX7rbZBcVV0ly63RdhLXYDfqFii
         jkobCNuUPgpbuR+H3pGAl24P+NuYyxDLq7XyWd0Ipa7hhSWaLCavzTaNb4PExBMH4+DY
         IvJcMJ+yzoR4OLnQ4moif8uc4zcOe3Y1k2K2Ck0i/BUVP+WE1gEBTXD2s7vK98HVLIHr
         Cq0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920208; x=1796525008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3CaNphA2/6V8UNcSalG5w305ta+5iT96FUlJJg+0fBQ=;
        b=LQy3WSvTVShhvrFsan4Q3LIuQRasy5dybYKNZRhWkBG8OAw1RG0GHvMVWQUlnGQsV1
         RO7oMMPbUxk+VpIOZuWHVxQh5KwdO6ebJBu3YYugahcSwi6znk9Q9lGCV3i6tl4IxUon
         QU/JaQU5N71DAYeXv9xNQIdX9bFMi3L+3jNs1a+Sn0v0/QeonZK8i8uc+afs2k0hauuA
         LvsOlyQg4dqDzQutIbjnAbo24NMTSn3kjDPtl/PQEAHFuncrBEKkPl0V0ATK+pUKo9XV
         uDbDjqA+xwQfq68hwzHTbC27E9BkJaCwyrbv3Lu/3bieS7KU1IwDGJI6cQMWvtkDpibN
         IhaQ==
X-Forwarded-Encrypted: i=1; AL+hErHIU2p80JiJBC7QvmofzDw4hbMoQqVxA57hJK4gSLSIQBbsQFmHj45eVR59RVXfwB3ocqR5@lists.linux.dev
X-Gm-Message-State: APuU4Z8xo73xuMH3nHM6xtk4irXE96hGDE0YplPlJ+Hn8vXu4MPJm3lV
	FUKMNU00OkIFP9FINrQoVPa5ZQP/mwbJfffP0tcZ6x6U3KvvTZSFAIL/
X-Gm-Gg: AZFdTZeax/GuhIwEnwztlBL/R5oPtscbBUk3358F1h0mkA2TaC7XeDxvOZUtv9BAJYX
	VbPFm+Ba+92wNdbWMkq3en1+h9qILUKGcAFDUP7E9Ucn9A9OouzljOBo32F3HwMdP3uOw+ZAgXA
	CsDI2ByEP2ex1nnNWBLLPzmR7dlj4yIBBb3+J+0QuqPL0uWoX3KmwX0lGuWr9eoA/F8ym/mu1lJ
	wz5OT5W5HlTnYc4v+OfpAium+mayBwAbTNRCIUijIJ0iqYr5GnLYtfdo2o4gyKNIbUzOVjXRcWU
	LZcEka48U8UkOrROozLjUZ2tGWpjC3VfWe0qoJqGHTqRIN8XLKvptXdxNepDqmJVmHTGXJuBijk
	YHFIk8IiQnkIISdHyQh9eR8oirgY6AFrFgp0ACcc27BMTqPR5+XkaVu00wmheBrT7QpdtFelbx7
	2Z15UY2WEtHxbU+ONV5NJXONW5P+Q0EvWwPsb64bmwzaThH5lrCE5p1FnfxsdyGyKeq9925Fpwa
	9lgp7VSn3cFNZDaapwfU6zcD0ZgtoqWZBRbbhQ5AVAyEJLAhmuPwo7SNIZWZ1kcvWeEL1z6V1fP
	Pct+nrhX2yoKRv9j4kYnbRMB
X-Received: by 2002:a05:6000:4026:b0:4c1:4d45:f5e6 with SMTP id ffacd0b85a97d-4c14d45f76cmr8517039f8f.12.1795920208339;
        Sat, 28 Nov 2026 18:43:28 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm46551960f8f.35.2026.11.28.18.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:43:27 -0800 (PST)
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
Subject: [PATCH v3 0/5] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
Date: Sun, 29 Nov 2026 03:42:28 +0100
Message-ID: <20261129024233.2361718-1-koray.fra@gmail.com>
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

Patch 1 is a preparatory cleanup so that the code in the later
patches can be formatted better.

Patch 2 is the actual implementation, which introduces:
- fa_xflags_{rw,ro}_mask fields to struct file_attr
- fsx_xflags_{rw,ro}_mask fields and has_masks selector to struct file_kattr
- AT_FILEATTR_MASKS at_flag for file_[gs]etattr()

These masks have the following semantics:
- rw_mask:
  * for filesystems: advertise which xflags they support changing
  * for userspace: specify which xflags it wants to modify
- ro_mask:
  * for filesystems: advertise which xflags they support only reading
  * for userspace: ignored

(More details available in Patch 5)

This allows userspace to not have to do a RMW cycle when using the
file_[gs]etattr() syscalls, avoiding possible race conditions and
simplifying their usage.

This patch also introduces the missing FS_XFLAG_PROJID flag so that
programs like chattr can leverage the new mask API.
FS_XFLAG_PROJID is kept out of the legacy FS_XFLAGS_MASK and so it's
defined as part of a new FS_FILE_ATTR_XFLAGS_MASK group of xflags that
will be used moving forward for any new xflag (like the one proposed in [2]).

Patch 3 adds FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT (as FS_COMPR_FL and
FS_ENCRYPT_FL counterparts), which are needed for Patch 4. This means
that old programs will also get these new flags, but that should be fine
since xflags were made to be expandable.

Patch 4 converts fs/ntfs to this new API, to show how it can benefit
filesystem drivers too.

Patch 5 adds the Documentation/filesystems/fileattr.rst page that
explains well how this API can be used by both userspace and by
filesystems and the various semantics.
(It doesn't go into *too much* detail though, since that would mean
writing the code itself).
The rendered page can be found at [4].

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

Thanks,
koraynilay

[1]: https://lore.kernel.org/CAOQ4uxg8aVcWyNiFDk8djdn-M3xJcu_7-kRxVq9jjFsbcGp1ew@mail.gmail.com/
[2]: https://lore.kernel.org/CAOQ4uxjVQ9cjV=_jBjQtNg9zCuWUEJT9KNYMKV+1jwBkHen5OA@mail.gmail.com/
[3]: https://github.com/koraynilay/xfstests/tree/patches-in-queue
[4]: https://koraynilay.neocities.org/linuxdocs/fileattr
[5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
[6]: https://lore.kernel.org/CAOQ4uxgJjy3TaORBkMOdef-JvzX2uA5K2sbMDEcLqmpkedsESw@mail.gmail.com/
[7]: https://lore.kernel.org/CAOQ4uxi6oyFj_A9nPbgGeSufGo11L2N=QxLi2DW=ZKy25YQ5Tw@mail.gmail.com/
[8]: https://lore.kernel.org/CAOQ4uxhA+93bo5WseLxe7cAvJHJ8eQodoQHLwh=iToyEVkeXEA@mail.gmail.com/

koraynilay (5):
  vfs: use goto out on error in vfs_fileattr_set()
  vfs: add xflags masks to fileattr API
  vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
  ntfs: switch to the new xflags fileattr API
  docs: add fileattr API documentation

 Documentation/filesystems/fileattr.rst | 530 +++++++++++++++++++++++++
 Documentation/filesystems/index.rst    |   1 +
 Documentation/filesystems/vfs.rst      |  19 +-
 fs/file_attr.c                         | 379 +++++++++++++++---
 fs/ntfs/file.c                         | 109 ++---
 include/linux/fileattr.h               |  19 +-
 include/uapi/linux/fcntl.h             |   6 +
 include/uapi/linux/fs.h                |  37 +-
 8 files changed, 985 insertions(+), 115 deletions(-)
 create mode 100644 Documentation/filesystems/fileattr.rst


base-commit: 3857587d9d6fa44d40d1c73bde6a39f6f7a5216c
-- 
2.56.0

