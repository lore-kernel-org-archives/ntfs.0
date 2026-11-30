Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067884;
	b=CMn+d4fkr3DMJvfRirvMSB43zyYpgTNsmIzh+RIfaQTaNozwpxM+kpJab9vbYXfiQfDN
	 8ClIyGhQm4jVsIyK9yUr+mQMywyJgYhpbjfJki2F+d9z5XthACv2uMbeiHIuJBrM9uBxU
	 5IGN5X8R4a9N0eQ6w9dPCNZdF2R376f41c3X+KzeJ7sGzqlM/9kHvTd0otmI5PkGJRFPA
	 xS6AainL6Ec1uewAyJZEPvu8F05p/U+mVP0S2CmQlOzEOkl3I3dyIFeq1Xymgz6/3hAG0
	 hHP7HLjboKH1DFne4j5hMBwtKKyHv1K0buA8bjePmwO9RHZxcXMs+eRXvz3BcXXlerg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
	b=1SyaecuUJgAc0bfqcZ/e6r6uM70i29qAbTEvT2LZwaBes1cf1CwMfpI2JhL6S0loqx8f
	 L+XKOYIJMr8tmwo/7CITrF55dWn5nfI+P1WzXH99c6XePpBcHUcWEOfolLNzELdkgAEIx
	 YdT5nv2bR2jz1ApldWfPQvU0QxVyhuPm8Kg4dwX3UOjZ3oTiaFZN2bbu3ESt8Whnmhms6
	 dqj+ivJomggANy8ZB0rQImgg55p4q1LlZ23IyIzeYD5jn9Uf6cuoIPFMckb2qfH21HqUw
	 eEjLJDThvniOiR+FQqJVdEGXlyFjqCEXkV9pmZLfuR8kRzWxYMfIWc58vew/7azcF7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTs4AvKY;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9160606A332
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 19:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9160606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTs4AvKY
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ab4354db11so107558171fa.1
        for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 11:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067882; x=1796672682; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=TTs4AvKYWuiKrCuEvCan+eX6F1cYAoKVuLrmgDlF/spg/5evsRo1iEWziJKnlI9olN
         DLRTP7BXE3QhfN0G903ujpzBBPPu5yQMLB+gFh7EnirEllNozQ78bggWpBEP4Yc9cEaP
         TcFM7P9TyyTsnKnAkOhm0QR/8RNmN6L/EB6FtrUiveLs4TJ9UjYLfTKE50afXr8yfd43
         BheUmd25MmSNblJwCXWwF2auKPtb8bCGNHryWDV3VNvx7DUXVhZupW27K5sIVRJ53ZEl
         h5YGNAUoyQsbinPvIkoZ0P4ahCs6iMtAEJbJEKdH7qf8/Qk/SkxtB2qFP9KtZRQH1SG0
         4LOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067882; x=1796672682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=NpeC2P/yAYyQrxBKMHoGhq605YlP1qlRYLRcNXqKgWiWgU1tV2xHMCsRar5E03mtbo
         QP3qGF8P4tJ8F72zlUGmmWj00LZG1fAgdzkupRYwSCE5R0+6PdxO4/4n0kvwzBCw0+K7
         QFaaZopB7DNmigvXg+KBhHvLOchzyHxnEQXfbugG37CwvAVkaDcG9LsSp0kTc6gOjJSt
         vvj3Q6rDbsXje2+H+ebodwDr5kWJ/L5GxBPgbmjZKlzQ6QTzeNhBX89Yh8bWYSqcXLRX
         a/IH2TW9ItWsHb1FmxsVuUONYnbTqjIS4MOvbpbGa19LpZQc2939DRAWxIO8KZjayOe/
         biPA==
X-Forwarded-Encrypted: i=1; AL+hErG9UA9IE4Y5IK8hHapiIIKrLxAbjLIVYpthc8kGlO3y8V5x2DPV1cOYOe0O5Rqxp26u3zlN@lists.linux.dev
X-Gm-Message-State: APuU4Z9EpCpsFBO7wkJoQuLy36eNuyAQcjUTkrmXHKMdmSdN77k0R8vX
	ANt4b6zmlL3eXdmo8VKao+1B22DhntixMWXyLrTX5RI8x44oKebch8xz
X-Gm-Gg: AZFdTZd6PgbO4M93O8q6OvCbrymdH1F32p2tb8o7TuHnDVGQCgwQot2yhS9+/LthaZ8
	I0LfdbNTaTiy8AfZ0sC2WXLFgfQgZkpx+fP3BYu4uXhdAcIlbnr1rGFabvWYeCag157q7Ll9QpT
	QHHiGeWEMOzVzVRTWufyK6pvxCtPe25W9GtiOdTdoged5oWM6ixuVRNWNEhFNM3BNGE+Dwl76ax
	Wkl1slT1gOQ24IKc45TESYGn7IwrqA8eMzWyLV+7XMA7MY2FyMMLliwW4/Or9DuRLkiUUJnwSVv
	CoP7gqjNv7uBUWHpNWNNQ577BGRvFfMw5CXYifygfILlpNnz75vnp9xAIv9G66HIJ30T8fyqzns
	GTMv2ofrkC8p0klXB1KXGyYl5QghKjN/j597v/g6hb9LOdlrHCh0gX8Hf8DpXYF68idcDdIf1RM
	mMzmJVF1TK4w2goR9GtwjOyTt63HvJ2x3FH41JktpYGveXkwlFKhPmK48KIiCXmGfGRF3Jv1wsb
	53LlCiJKkfGGgrJCMpfZ8KC9nC1jJhrzLjbHbXFspKPBnieu2kexvR0fRrwDSFT3JSifU+m9/de
	cEc3sNRa3rN5DYbT2aXVyxrlLqB48R7/5pJIiF7MkNgwghCgWjNt0bYuP02HYgyG/Fm6+aIJWpM
	AATsAqko4zN/cfSvc6mn7mqahRlirwo9QDxoKBXXKoDJjlGkQVa234xfSyOA=
X-Received: by 2002:a2e:a805:0:b0:3aa:f8c7:d10f with SMTP id 38308e7fff4ca-3ae7f8d52a9mr93907481fa.3.1796067881691;
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegc87delgtevwp-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9c18:5f1f:cf38:e609])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3afa4fd8fe9sm40821241fa.2.2026.11.30.11.44.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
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
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Mon, 30 Nov 2026 21:44:35 +0200
Message-ID: <20261130194435.61572-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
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

On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
> Hi, can you try with this diff and setting both get_only_masks and
> has_masks to true in ocfs2's code?

Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
flags again, so the may-share series can drop its VFS patch.

One case broke: on a reflinked ocfs2 file, file_setattr() with
AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
old_ma->fsx_xflags, which then include the read-only may-share bit. That
bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
where fileattr_has_fsx() rejects the request.

Could you fold something like this into v4?

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
 	/* RMW filesystems expect to not have any globally read-only flag. */
 	new_xflags &= ~FS_XFLAG_RDONLY_MASK;
+	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
+	new_xflags &= FS_XFLAGS_MASK | FS_XFLAG_PROJID;
 
 	new_flags = xflags_to_flags(new_xflags);

PROJID stays because the code below reads it before stripping it.

With that line added, all my checks pass on xfs, ocfs2, overlayfs
metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
rw_mask returning -EINVAL as in your tree), the may-share series
without its VFS patch; x86_64 under QEMU.

Thanks,
Lauri
