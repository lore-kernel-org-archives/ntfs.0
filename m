Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957838;
	b=DqbddXW28M3TpCo2ebyIAR1bA3gTsy0ew2KYB2GZodWa4NfKKfXVm+oeht2CJeAUHMOW
	 60VlqHOJI+XpQ8pbCZn5Mrn0uYx9n32TgJ8Jub23RVyzvtsl0425T0dYB4Djd0OA71GqD
	 vxzGdFmeRNXTU20NkiDcdvEBIRrzpYinRRCQYjvCUVUdEfFUNGIavxW3p2fG5kxBnaUS0
	 8dje2WiQMtYenDH2AA3R5NZst8drXPLe9GNl2Y56L75O7AIGd5kpvbrzFt2FaL2ir3p61
	 pJyfj+hsnTq91b91T52N/SNu0xVedEhU087UaEitMusESG2K43UIzclJxgAvj8xfAOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=40SoilEFJD1KLyo0u6fuFjRTobROX8sdbcMWh/KVnyU=;
	b=31jDGwoVL22JMIpieo9DKxjqXfeiykwR9pW+UYDe9jYfwT2IY0CslDeirSf8qo8cuQ1S
	 gbozplK91z5Bagk9yV4NI1eSYX+lHp2y3D/wtxl1fCQsOw8lWlhvNPScDcfxRvFk4j2et
	 T2PT+dznXq/XJQD7r0VCoIJ0+QyuJwQayL4GQCRCzDqn+RPJyhPjSc7yezVNuL10t1Ki1
	 S0KLMLuum+kwfg6JE+LoT3lJAwWRLCY6WkPfw4+ja/o8uoTXZe+53a/OWag1XcIUL3w11
	 v6YlCwSB5TsXcX2P7+eONcHpTW7C3WTDR0D42HC11JdxLrq8TcIFms/3Wyz4ztADzVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0Oiu4gq;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8096B606A327
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 13:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8096B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0Oiu4gq
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c126f80426so8978756e87.1
        for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 05:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957837; x=1796562637; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40SoilEFJD1KLyo0u6fuFjRTobROX8sdbcMWh/KVnyU=;
        b=s0Oiu4gqLI/25V/H1qT6TXNt4wAFLHa3qvkPCX49ZD+qf6xa7y5Kb7FVJhH+NyeZN/
         fDKehMdo87ZAnrPXmFJdXlUvARTxjxm4PKc89jonqj38c7JGtgUBIHgLV2iY5CyjCsDI
         jKlFGkMHP4sxRvTYCfMH8362Fy1iAW0GpKTs825fkC3Q7s2RloB66KXJpaIuy6IMCLmt
         LBP7fZVEm7aQDSetiw0K/dwtwUPOxAh1qluSwxsQcNacpETH/vWCDz9R1+Iy6njKw79N
         ZlhHdPncTsT5TKfgPVvXFImJ5xZEeZcMoQf8+PW53YIewXGk8gMBdj5/ovajNpObLzNO
         CFeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957837; x=1796562637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=40SoilEFJD1KLyo0u6fuFjRTobROX8sdbcMWh/KVnyU=;
        b=M4Eql2g9SJHFRbFQxUE5/yNYVCCfYw2ApBTfdOSoXVNZsIRyyBTkvGQz9E2B4tv2pw
         VElQV1fwEC4y3hPvIQV31VvO6L+yozpcSr8CtpI/B8MgLK3KjdEzMGiYVzgf5vv68h/B
         SYKjuEYMqrW2PGqyj340WxUTzrtIxoI35UCE579gSIx3uwNbIUu0K1cEBc5S8u92f3f2
         xNn++iVAOeSUQUV374bUafkFXRrpd+2otTYf0m8nsMzrvmMfNCxr+RdJLxzMPII8t5mG
         TbAeo4lXBaWh2E5RlXAC+QSSqbgWHDzhrvAd/UZl45Xfp7I+986o1GZMyDyei4nFefgj
         /3QQ==
X-Forwarded-Encrypted: i=1; AL+hErGUG2cX9MxJ54/xu7TiphF87KuHieVX4sRXj0hlVA2DakQjs11IDp7nmveYUagE9qwqjRu4@lists.linux.dev
X-Gm-Message-State: APuU4Z/jJyHyZvIxb7vT4tOsxFaS1RWWFrUP++e2NNSqcQPexFYASZOH
	zhT32w86Sxiu8VEoFnTWPe95WyaLpVOYOopH7fJXNTy6Bx9qYz7fuGbg
X-Gm-Gg: AZFdTZfdNvuF3SxBKVia4tZ6+y6nMOyXNnkAQz7J3UgVHkcjUPceA1qUITIPOeVopRz
	YeuKOyKqQyYcVWmJlNg3NhzGldarBnl3PxZXTa0a9UBH/4+8hOmFPCgzJ6hEZiWpQwP0pMbN5W8
	ktzRSfSKphpy0lhKS09Rcf0t7zLtBU6eF6a8JN3gNFjtq1I2eSWVRa2xoUhjITKqSre+2+Vg8eV
	kAggF+qdOn7A3YysW1uQ3PD48fIw6V9UPfU+zeg6BhT31jwHJyrSvN54929VR0OiRcn6SJ7CyCx
	NUrJwhPwR/UjX/LGW5YX4QtiSMdq0K5Cmzg1nzTsyivFded7Lf+whDcRc9CaxeROy/aWJ6siGRe
	sloD7HYaGUQd2eMVhqGN4Lnj5mUKdK744ULuT4H6X4lajc2o6ze2xALMZlcZ223Hni/IP4q41Ah
	sUM9Acn7zz665fW1zYmeZuO5wIEyJElha45n8pYwTkaVInFFWGvSk2WxrB/CrX+hJ7HC7NtC3IN
	8Gv9gQibZy7/RORlQCBvyDz7TSU85+R8vl7RurQmIfrLdPgw/OVtk6g1KPUAeFMUts6D+qSlNLJ
	KtmjPtxO5vmB9IC09cG+auiSx0m/lcIKEsx/L8gIw3IbJv/JYOvsvtsKkpPhLgFasWAhlPJR+U9
	YavdfMEZcOEhCm7Bx6bj2SeXZkK9HGxHqxhg9iO39to1+BhaOLSZjn5Q5Tc4=
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937b with SMTP id 2adb3069b0e04-5c338ba94bamr2805257e87.36.1795957836439;
        Sun, 29 Nov 2026 05:10:36 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxeelhjcjzleaeka-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:297d:e668:90c3:9a3a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fdeasm80640031fa.15.2026.11.29.05.10.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 05:10:36 -0800 (PST)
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
Date: Sun, 29 Nov 2026 15:10:24 +0200
Message-ID: <20261129131024.92875-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129024233.2361718-3-koray.fra@gmail.com>
References: <20261129024233.2361718-3-koray.fra@gmail.com>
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

On Sun, Nov 29, 2026 at 03:42:30AM +0100, koraynilay wrote:
> +	if (fa->flags_valid) {
> +		/*
> +		 * Assume that if the filesystem supports masks it supports its
> +		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
> +		 */
> +		changed = fa->flags ^ old_ma->flags;
> +		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
> +			return -EOPNOTSUPP;

I would like to ask for a change here before v4: let FS_IOC_SETFLAGS
keep working for flags that the rw mask cannot express, instead of
failing with EOPNOTSUPP. A sketch and the reason follow; would you take
something like it?

I ran into this assumption while putting the may-share flag from the
FIEMAP thread [1] on top of v3, in a series I have not posted yet. The
flag is read-only, so it is reported through fa_xflags_ro_mask, which
the VFS fills only when the filesystem sets has_masks. My series
therefore sets has_masks for ocfs2 as well as xfs. On ocfs2 that broke
FS_IOC_SETFLAGS for six flags it accepts today. Five have no FS_XFLAG_*
counterpart: SECRM, UNRM and NOTAIL on files, DIRSYNC and TOPDIR on
directories. The sixth is COMPR, whose xflag from 3/5 is read-only, so
it can never be in fsx_xflags_rw_mask. Each set failed with EOPNOTSUPP
(QEMU, v7.4-rc1 plus v3 1-3 and my series); without my series all six
work.

ocfs2 is only the first case. Of the filesystems in v3 only ntfs sets
has_masks, but ext4 (DIRSYNC, TOPDIR, JOURNAL_DATA, EXTENTS) and btrfs
(DIRSYNC, NOCOW) have the same kind of flags, so neither could set it
without losing chattr for them. COMPR on btrfs is the case Amir asked to
footnote in 5/5 as "RW only via SETFLAGS": with masks, chattr +c would
fail the same way, and the footnote would no longer be true. With the
fallback below it stays true. FS_IOC_FSSETXATTR is not affected, since
it has never been able to set these flags.

The sketch, against v3 2/5: when an FS_IOC_SETFLAGS call changes a flag
that the rw mask cannot express, give the filesystem the full
read-modify-write request it got before masks. The check quoted above
can then never fire, so the sketch removes it:

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
 	if (fa->flags_valid) {
-		/*
-		 * Assume that if the filesystem supports masks it supports its
-		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
-		 */
-		changed = fa->flags ^ old_ma->flags;
-		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
-			return -EOPNOTSUPP;
-
-		changed = flags_to_xflags(changed);
+		changed = flags_to_xflags(fa->flags ^ old_ma->flags);
 	} else { /* if (fa->fsx_valid) */
@@ static int fileattr_set_convert(struct file_kattr *fa,
-	if (old_ma->has_masks)
+	/*
+	 * A masked request names only flags with an FS_XFLAG_* counterpart.
+	 * FS_IOC_SETFLAGS changing any other flag (e.g. FS_DIRSYNC_FL) gets
+	 * the full request below, which the filesystem handled before masks.
+	 */
+	if (old_ma->has_masks &&
+	    !(fa->flags_valid && ((fa->flags ^ old_ma->flags) &
+				  ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))))
 		return fileattr_set_rmw_to_mask(fa, old_ma);

With it, all six ocfs2 flags set and clear again, and nothing else in my
xfs, ocfs2 and overlayfs checks changes. The cost is in the contract: a
filesystem that sets has_masks must still accept a full, unmasked
request from FS_IOC_SETFLAGS. Every ->fileattr_set() does today, because
has_masks on set is new in this series, but the documentation in 5/5
would need to say so. The other way I can see is to keep the masked
request and pass the unmapped FS_*_FL changes beside it, which needs a
second mask. That seems like more API than the case needs, so I would go
with the fallback.

[1] https://lore.kernel.org/linux-xfs/20261102193533.93690-1-lauri.gates@gmail.com/

Lauri
