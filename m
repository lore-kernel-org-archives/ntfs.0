Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844457;
	b=FWNrE4d1OYEKOHBAHBc3r8lpIp9l/bII0uR4N2qi6tE8OZJkdQhN2fHLYL0dHoZ4AqS2
	 kpkrjYpIglqTbJbPGMvqtXIGqTzHnzt0Ik15fc5IlfHHqYfhBOgK64qTbGpGX5Aulxz76
	 SvN+LxUpabx5v+bRs0N2ROtaMd09DdZYAHZSWfeecsiC3T/Cm02QxWAKwlpUoC1qEgplc
	 HPlDuUgsv1lnIf/U9cyOVTZzp1lUfX7sKBuh7RoyfCVtdny0jsuE0/52AufHrBQPbnkVL
	 2VIKmKgDgz3RoeUORpHY++AQhyXlxKSh5Q+dy6gC6iwjkKc/IPUzXEaziVc00FKObMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HWZsGgkzjpBvDXuoXSIl2vNmOE9ZjCTAKMc797URHiM=;
	b=cvOILZYBShjf9UgawHAgWtDtyW9EmUreyM172c46WMMRBr7ohsb1Uy3RpFIP3ThI8K9L
	 Inc7R2TvrcSxRQLbJNI309fjG+BcDNH3kB22tfKAEHPZijmXQ4MyeM09XTGTnNg4EuYFr
	 NcsNFeCYspmhjlt8mWsIPOhyicBHqSfhOz9TUjR06hCIUl9R+Oywt1p2ZMmushOIkKg+u
	 //7R9pPfiHDVS1pXXWYt301QwuamQYmuET1k3UVl770Z+Tu4Y++Mb7POENrZG/Ymp3e1N
	 6c3hoJQb8eZr/jAREFkYbep+uBE/F9dPaXVBbvTEwiKX1EDOO6tn4kiektY+2lfSQbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKyewiXw;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5F5606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 23:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C5F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKyewiXw
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-952e8420bdbso952558885a.2
        for <ntfs@lists.linux.dev>; Fri, 01 Jan 2027 15:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844456; x=1799449256; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HWZsGgkzjpBvDXuoXSIl2vNmOE9ZjCTAKMc797URHiM=;
        b=sKyewiXwVghrwdNe8o8Q6vKNKOJxTnOhDiC+ts7b0gem2LiP1vylblDS9FrF7dca34
         BmUkyznz1Cg4lhHoM7TlgwyW3P6nEWlWy2a8IRnTqXUe7CyUVZ1xvbt1OnMMS/kj4lYv
         GvKzBKD/4Xq8R/4+hi0LlaCkhuuJqBrGVltBDuwYuZWRuGVrCeuchVUOa9aT/Gp4xcQZ
         r914pTdIsXRGmk6BbjFsso2Zl5f0jyP9VC7TnO+M2jT38u0Xu/HST2IoOHSzpH5yTEEy
         ThZSwDwlBzUS1RFRIEFUVWfkbr7ZGBUTCYpwyFukhmEJ8ZiKEgVGbVh6R9lGFOhVWWsx
         CY/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844456; x=1799449256;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWZsGgkzjpBvDXuoXSIl2vNmOE9ZjCTAKMc797URHiM=;
        b=IhuR3yid9ExVb3R/cLxIusS/J3AskSZnARMC/YaogVEhgDhmB0ETj4u1tJb0a09wgi
         UNohma4UR1NzbuskMAIdYlO6TiB71k778Scfqb+bi8Crlf5aSHmGvl76cMdCwGTIkAqC
         Hah7rexwH1VfSfGyHHpqyHQX0SRAyU4feggwDpfi9xUVDnmjvL5g1saphreHo7NbM4el
         VOrY+Yvo7K3Fg0qr28H2wXPQ1idcL3nGWGIKPRl9eTG6zjAo8hCxajr8TnMNkAuDblvu
         hpPb9NiAIVYPSb+Xo/7jFiwcMgxROaROB0Udjns42ypv0Qmu0tUZcUbNza/T+yQNkKft
         0WVg==
X-Forwarded-Encrypted: i=1; AL+hErGYrQ75VIEjxxK9sYLu46nPS0KCuZsLkPMsDCCPaaZNDynsWKjvK/pECSi2BraVQLlKH6mZ@lists.linux.dev
X-Gm-Message-State: AB4q+uGP7m277U5sOvvYGn8TZ6kl8DsSBTPR2CkfnB7+0pYdEQ9f7RFl
	Bjj7sVnMQNezTlJyZXs06sSuEVx2D3a7AmnV7Cr8q9CiaVRGbgNU1PFr
X-Gm-Gg: AZFdTZfJv2bnzj6kY+rUrZxkm2qLkbrR3fvpG66lEOyzbowI5BAMsGIA7HFa6xfGUL1
	5VlDKC3esVQ6qhBWmoZU9Hg77getjymbd7UzrxekILj2odKjnXJ7R8McUC7krAItPcXQ+GMBy0P
	QDi0GkrP7Sa5nkPjizF2lEKUFfXIAT8+ef4CDCFYgLqJvyDde8c6iFciw3Qa7VqTwAUY8nVlRhS
	79BL3fDJI/AE1X4cFnLR4+MC8dNmGQ5poZYIzNIYj32rJnDMyzqL+S4xo+Yc4UKSYuM2Sg9o9lz
	i5OAofXjc1hqeaRH9lxQTHwoJvL1DLIC3fHAG/MFqVL5a+iVzoBPsUaTduLAQ/az2fRywGiCDtu
	fnMzSqtjTRUC6LvjSnReP/4u21lDTLalBsbkFAYCicrrs3VVnqzoL1Wd1F7RTKGz8+CQXDYSYpb
	nLTm29f/NWMwL2wjB5hcGe8ah23Y6k7gG8uql/6I4CnB10wAM+lp9QqshmpryUXBgxxMHmYpMY4
	756KX7WvQQOj+6Lp+X/1tlq/0nPJgCRkLxPtiBZMi6IF4cqvLGuQSs3U7308biBmdVqZK7NM570
	oZyqLl1pw1RIMmzyoaWjGnZ+NRAVhsY0bXcxmVCYJ77hgP2/7CZuwC7A0+dx9LZamgLNXmSsrGU
	w/dEPjAJKJA+VZaUwb997vqXfHyUtKft+ZUk8W1C5wLrSlfdmrnavYjqbEVhYF5NQNh10Kybxqh
	iuag5v2/xnFISxvsu+N5AO7wh1VHA=
X-Received: by 2002:a05:620a:4449:b0:949:70ec:7e9d with SMTP id af79cd13be357-9562c002b9amr6187291485a.14.1798844456086;
        Fri, 01 Jan 2027 15:00:56 -0800 (PST)
Received: from battlestation.varone.cloud (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-928e79646a0sm1186346d6.9.2027.01.01.15.00.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 15:00:55 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [BUG] ntfs: old files lost if power fails while a folder grows
Date: Fri,  1 Jan 2027 18:00:52 -0500
Message-ID: <20270101230052.206241-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

If the power fails while new files are being added to a folder, files
that were in that folder long before, and were safely on the disk, can
no longer be opened afterwards.

ntfs_ib_split() moves half of an index block to a new block and puts
the way to it into the parent, which is the index root or another index
block. The blocks are written with the $INDEX_ALLOCATION inode. The
index root and the size of $INDEX_ALLOCATION are in the folder's mft
record, which is written with the folder's own inode. I see nothing in
normal writeback that orders the two. In between, the disk can have

 - a record that leads to a block which is not written yet, or
 - cut blocks, and a record that does not cover the new blocks yet.

ntfs_inode_sync_filename() can also cause the second one. When a file
is written back, it writes the index block with the file's name at
once, also when the other half of a split is only in memory.

I have a short script that shows the second one. The log then says:

ntfs: (device loop1): ntfs_lookup_inode_by_name(): Child node vcn 16 is outside $INDEX_ALLOCATION in directory inode 0x1b.

I saw the first one in a recording with fsync() on the folder.

I recorded all writes with dm-log-writes on Ubuntu's 7.3.0-27 kernel and
the ntfs module that comes with it: 300 old files in a folder and 300 in
its subfolder, then 2500 new files, no fsync. In 3439 of the 5067 disk
states some old files could not be opened. The longest such period was
25.6 s. That is not a vanilla kernel. I have not checked whether chkdsk
brings the files back.

The script puts 300 files into a new folder, unmounts, mounts again,
adds 600 files, and copies the image every 1.7 s. A copy is the disk as
a power failure would leave it. On ntfs-next 8f2594c03330, in copies 3
to 5, 147 of the 300 old files cannot be read, for 3 to 7 seconds. From
copy 6 on all are back. Two runs gave the same numbers. The script first
adds a line to 15 of the old files, so that their writeback calls
ntfs_inode_sync_filename() after the splits, and it shortens the
writeback times. I can send you the script, .config and dmesg.

Mainline 4282ca8931bb has the same code.

Baolin's patch "ntfs: flush directory index allocation in
ntfs_dir_fsync()" [1] is about fsync() on the folder. It does not
change the normal writeback, which is the case here.

In my own copy of the driver I changed the order of these writes, and
the script then loses no file (on kernel 7.3.0-27). That is not ported
to ntfs-next. Would you like a patch, or do you prefer another way?

An AI assistant (Claude) read the code, ran the tests and drafted this
mail.

Thanks,
Richard

[1] https://lore.kernel.org/ntfs/20261224151735.665840-1-baolin.liu@linux.dev/
