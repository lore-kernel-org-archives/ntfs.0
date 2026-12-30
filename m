Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798674950;
	b=OdIPpUf90Y3+2PSHVtzxINuue3kIO1eYd2zRGub3vaeLqr0vLtVTYwJjpGvtO7qhB1LJ
	 1whXwFFNH9ipy3ZZDJZA61qjTv/osIRD36IkAZFLP/VePBc+XXhLeQkPzAyz6b/5SkpjJ
	 BPUAUjj0ANl4H4JEBPfipuET++RsyxKGg3CwJ226OeCfkXd6us1MxuyHwKg0TuiNRJlKg
	 vH23k+iwv1EZEaX6naGSnsJKSo5W96zknePso0r0BYMA3sGXku5/cvtqXu4f0JiZzd5sF
	 PODWOttwNRXLU1fPTo8F1AEUQVnKyxE5TXWh/iHWr19vEsQ1Nx+Vq3YB1JiQ7jD52kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798674950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VG4RL/UBNjbDvSTcPOmBTsyg40FsFeEALHFiMacNvyU=;
	b=l0v5MAcKk5QraB0vzKI/1T1UJGzWlvL/NUUb938Y2xZyVhM77cjMxTHW00RAvpTgBeF+
	 DkaXP3eiTPKgWK/vTR7darivR2HG9GL7EUwhln8ieXy+pCDPgs7xckH+0dqIcjT9k856/
	 YsJHu+ZYbK5c3la989j3POYxbwH/qR/nfg1DyPbfYNWo67va/sBLlRhCFHMUGY1p65Qm1
	 0foLD44Kiab6q7x1WzWRz5PLpJ5Zz6MCQSzoyhbS6VP02Zy7iHlA34pjK/FQRXbzWgLbl
	 SNrVtceuvv7qZIs2J/E5J5arpVwrcYwePZaP0WDv9vSKQOdJ5FQTPJs4rKbJ5Q8pR/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zo4bysQC;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816D9606A31F
	for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 23:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zo4bysQC
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-924848e9a9dso85620276d6.0
        for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 15:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798674949; x=1799279749; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VG4RL/UBNjbDvSTcPOmBTsyg40FsFeEALHFiMacNvyU=;
        b=Zo4bysQCM/9zSgHljFYVtj6RN0BkHArqpx62Kxmef6Lf+rh6CSXeYKTWrsiItPgvy0
         05hD08yv2gCs7Q661Qpq/YmLBQiBGwAHSQ9avqpQ0tTkiQG4s6sXqovO4WiiKehwX8Jz
         6LjuK6uuBnOJpmutTedBnOkxhNWrLGXT5hVn7bNDi2r1p00uBPBOtg/lOZu86lWsodKD
         9l9jGYi3Gdf1NAkRak2v6nPTE+CMLOcws3OHYOSKJ+mKFKCfWssrkWfU+31oB4nVM89u
         L2o/9lcM+eno5jDVjWSpydRDr4Bcksd22OS5IZ4CE6su4zZ58fMpq6jptmGEv3lb+nDe
         BnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798674949; x=1799279749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VG4RL/UBNjbDvSTcPOmBTsyg40FsFeEALHFiMacNvyU=;
        b=L0naJsTUNOGys2Dmh2diXwGiYBuOD2GZ2QNQiQVsXHYYc8ziTBewa2Fha/nhwCnpsS
         uFCkc92SMVeboSbMvRhyEDMNk5PUHf4mzGU3EpIrojG45uw+qmq3ele/AJfkCy66VfM7
         H7gA75vA/q2/DC7JsXLtkmZg7+A7H6z+hcG07LYSlF/i7fJpR7sH48/CmqDqKBxB/9Gq
         GbNN+aQiTSwZOtDyRHppxJYvWHxotLMcqmUZMOuziNcWKEisEVyNdchVoV3za2w1MRXa
         1gCuwnDcHAwsHGsl0JacIAKxi8ye7SOY24/xWbGML9l1rdehk96CCsA1Tx2wCvTquoF0
         Bp9w==
X-Forwarded-Encrypted: i=1; AL+hErEstDHGicSAhiqCc3JRzW1yzLtFxQHD73POK3vCg4lIDOIikoScbz1H6LEW8f7vyZMp1WBA@lists.linux.dev
X-Gm-Message-State: AB4q+uF6/DVVHv+QSZ8QJ0mS0xbwTzxV+3O//00xXh9zN89bFxdk43QS
	Ev2zuMix1rzrZmcASONvLVfK7JIL6i5xnubtY1GDCZJYcWkzpKWQvT4P
X-Gm-Gg: AZFdTZcEjPB80+tZv5VYA1XHr9FFEcRYcJCPoUCp/RAo7HF/NuobsxUY2FLeT2GAoZd
	S6n2OwLxcFM+0fwyw6LUaHu1BGsmRRIhLSC1lkQrixWkmttS2Js5RWyKc6IxW+dP/dQXb7djakQ
	ZeGCsYqWf0eGIuupTSOkqPgYwouZvg1NdUCB73Y5mBBdQArvyrmNOfGcS2QTdmWGBmjJTohemnm
	c9iyM0jkt5LC2rOufA00AkLA8HSmSNRPqmjW23l0Rx648s+DL3wPqFBHKhZBcWl+nnxpeNJ5QCZ
	Dyc7neU+Y3C6AKIOgomivYz/NMqeKZKt1hjKcBm5nRH/+rxdOCMwKqS6z9PCDRX4xtZJDAuSwGP
	RWUw0fqfRKa2FGCzjeLK8K9Y3nxOgpfqr1QRqQkv/x/Mcu7gqVOCzCQyGJahLpQdL545ikdggsJ
	LhfaewPMiu0STAyW5x65mo+92LV3L5RvqXDKlwYXlWLOqn5tCPT7/CGNPAQJPA5qXfFrN9Nx0tV
	FeLK/Sn2GKO7RxgHEOY2Iwd82X3DHTqAOi1bbGTjBTvbZzLiqbwupPNwjLzsWzZRCNbbiekukl3
	WVGYbfZhL5c3Eavw7XK4tM3EDkt7GIjfoglt/GQcd7LbmP9EP5/TTWeKCQ1LVes0MdprS1ByHCc
	sd4LYsnnGw3tuLIuxFZ3+qF63irqewF3I6qRGwAq+tcsolUw8Sq3MYtOmxy5zW87WaSdFu5Ykmo
	3sjBjyY/5Guw==
X-Received: by 2002:a05:6214:848e:20b0:926:5fba:274e with SMTP id 6a1803df08f44-9265fba2911mr240785706d6.41.1798674949381;
        Wed, 30 Dec 2026 15:55:49 -0800 (PST)
Received: from battlestation (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92484c67a98sm265922536d6.43.2026.12.30.15.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:55:49 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev
Subject: Re: [PATCH v2] ntfs: correct a wrong link count when reading an inode
Date: Wed, 30 Dec 2026 18:55:45 -0500
Message-ID: <20261230235545.1332088-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAKYAXd_1KYeCCUMQdPcac_enZDMd1N59_PJDJkigaFEjOKazOA@mail.gmail.com>
References: <20261225222005.493135-1-rich.varone271@gmail.com> <CAKYAXd_1KYeCCUMQdPcac_enZDMd1N59_PJDJkigaFEjOKazOA@mail.gmail.com>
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

Hi Namjae,

On Tue, 29 Dec 2026 16:50:14 +0900, Namjae Jeon wrote:
> Can't we count the same $FILE_NAME twice if $ATTRIBUTE_LIST has
> duplicate entries? That could let rmdir() succeed on non-empty
> directories.

Yes. On a test image with a stored count of 1 and the name listed twice,
v2 removes the non-empty directory.

ntfs_check_unlinkable_dir() can let a non-empty directory go when its
count is above 1; rename needs that. In v3, rmdir() would return
-ENOTEMPTY for every non-empty directory, whatever the count says.
Windows 11 refused it as well, with a stored count of 2. The v3 check
also covers a stored count of 2 with the name listed twice: there both
numbers agree, and ntfs-next at 2e776dbff0f6 removes the directory, too.

> If $ATTRIBUTE_LIST is missing one of two hard links, unlinking the
> other could free the file. Can we keep returning -EIO on mismatches
> when NInoAttrList(ni) is set?

You are right, v2 frees the file there. But with -EIO at open, some real
files would be unreadable: I saved the MFT records of six of the 179
Windows files from the v2 mail while their count was wrong. All six have
an attribute list, and every name in those records is listed once.

Would -EIO from unlink, rmdir and rename (also over such a file) be
enough? With an attribute list and a mismatch, v3 would open the file
with the stored count (0 is refused, unlike in v2) and refuse to remove
a name. Hyunchul was concerned on 22 December that this could confuse
users, but with -EIO at open they could not even read the file.

Both changes are written and were tested on images of your two cases:
the directory and the file stay. Apart from rmdir(), inodes without an
attribute list are handled as in v2. From the code, neither way helps if
an entry is missing and the stored count happens to match. If you prefer
-EIO at open, I will send that instead.

An AI assistant (Claude) ran the Linux tests and drafted this mail.

Thanks,
Richard
