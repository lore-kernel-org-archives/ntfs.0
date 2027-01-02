Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798848190;
	b=tOuGJy8yUxXH5daZw+LXO0pu0IVrkTCT3lyL9fq5vUqv3KoT86rZRtbzTC2YIBpQm6y+
	 WZN8L2Lf6HnixkPT9bwVp6y6pW0vfbA9pDR/Ckx8E/jk5CfDwEDni8O6Y1n+NOFBTKGYo
	 1/0IsZ8O8x55PjIyPR+wsOGFqTrbxJuVL994FHbtpOWB9flG8SEC4eWIhhODViiO1Vot8
	 RtfLHxddEAP3gI/p0GMPl1ciLb2e/OvzoF2fJhATB5SrP59KmrNg0Xawtcp1WlQsKdgtj
	 6zlVr7ocPDCQP64GvlrCuFlP1E8IsKtGAXWD0wP7uYr5nP/1ahv0KXRK/3FVLziiflw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798848190;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xEfc0cbjeZuQHOAVWZS3+x9LJ6fGU6p9ExId0BUu4QY=;
	b=vXgcKso33X2Y4mO/U+qIYN6mlQM66/Mt2oZAnW/zrjUzOhqZrmFTIJn+JOqLiCIP/nPj
	 3vDSGEbU7V/LTlwv0tjzG69ixlzxraErHJ0NMEPb8m28spLR9jHVlE+VNn/1+SFpIaAok
	 dWMn+PYhZqRfFMTWi1J6FJ6iFSQK/YSCVon8dy/bxKxwkJI5mva4Qn9IwVuWGJeBmFQZf
	 7ldVWURV4jkNhU4pOWCiDJHFnlNvmfaf6NQvHrkue+uWVLPIofE4VcciWJjEmr85A2oyg
	 5PT1mkBAHPYT/FQV3qpWWk5etT6e7muU1HB2ZqqLuzkQbd4nf3elwy5TPqAwqWw5q8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ko2PaMB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF24606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 00:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ko2PaMB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7871F000CA
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 00:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798848190;
	bh=xEfc0cbjeZuQHOAVWZS3+x9LJ6fGU6p9ExId0BUu4QY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ko2PaMB0GhtoCjpAGJ1v2nWgSTO4obbjXWUeFGeTTS2HmyASSCKTR7N0Gh6ge5NL4
	 Top8Irm1nWDU8XDCb6xy+yFSYBXoY64Xcn966qpvrqBw2TixX6h87CLk5w8jOonX7P
	 9IknDtj+JEsdswwJVWjfqdzaqebi4DIerRhkwtZMCGZEC1kPoCvHWfrtEZeLOjmF6l
	 DpZqEUbctwuIrok7MIdQQKf8gy+qmZ0OhNSyqDyqOCFcBUBq6rQPskkivNVJIr/m9Y
	 fgiefe3PlJWclQ3GyJHz12R2uh/yVKgXhZzubKgPCJx6kn9ZtQepRix8hN89jl9R8v
	 Tv5YKjapN0I+g==
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso11895512a12.0
        for <ntfs@lists.linux.dev>; Fri, 01 Jan 2027 16:03:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE1O+gS70Sr6z58XMrwuo7ZAjuoyep/mNBd2mEKQumgbzJ9PO9lk+Da+x1oGkf9Tj1PqHf+@lists.linux.dev
X-Gm-Message-State: AB4q+uENi1X6PjWwNJL7yOvGyJ4VK6+XM6Baeghu4qSV2iAn1ST5L5+a
	sbHZyeXqHNjaYqCJWVx+aJGBBQkrje77zfM+3BOpPCZhbcTB1V7MMe5daJAZktNh7aC/HVE+17h
	qqb7uEeckRFyaiGl1OuA5THCJlX7XIa4=
X-Received: by 2002:a17:907:2d92:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c59ea4957d8mr2048294566b.0.1798848188666; Fri, 01 Jan 2027
 16:03:08 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270101230052.206241-1-rich.varone271@gmail.com>
In-Reply-To: <20270101230052.206241-1-rich.varone271@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 2 Jan 2027 09:02:55 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
X-Gm-Features: Aa3M54pdZOhTd1GiHa_8geLMr4OKQxSTVKXuHPa9FngqtoS2XE0ckmom8uT5FJs
Message-ID: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
Subject: Re: [BUG] ntfs: old files lost if power fails while a folder grows
To: Richard Varone <rich.varone271@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, liubaolin@kylinos.cn, 
	ntfs@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Jan 2, 2027 at 8:00=E2=80=AFAM Richard Varone <rich.varone271@gmail=
.com> wrote:
>
> Hi,
Hi Richard,
>
> If the power fails while new files are being added to a folder, files
> that were in that folder long before, and were safely on the disk, can
> no longer be opened afterwards.
>
> ntfs_ib_split() moves half of an index block to a new block and puts
> the way to it into the parent, which is the index root or another index
> block. The blocks are written with the $INDEX_ALLOCATION inode. The
> index root and the size of $INDEX_ALLOCATION are in the folder's mft
> record, which is written with the folder's own inode. I see nothing in
> normal writeback that orders the two. In between, the disk can have
>
>  - a record that leads to a block which is not written yet, or
>  - cut blocks, and a record that does not cover the new blocks yet.
>
> ntfs_inode_sync_filename() can also cause the second one. When a file
> is written back, it writes the index block with the file's name at
> once, also when the other half of a split is only in memory.
>
> I have a short script that shows the second one. The log then says:
>
> ntfs: (device loop1): ntfs_lookup_inode_by_name(): Child node vcn 16 is o=
utside $INDEX_ALLOCATION in directory inode 0x1b.
>
> I saw the first one in a recording with fsync() on the folder.
>
> I recorded all writes with dm-log-writes on Ubuntu's 7.3.0-27 kernel and
> the ntfs module that comes with it: 300 old files in a folder and 300 in
> its subfolder, then 2500 new files, no fsync. In 3439 of the 5067 disk
> states some old files could not be opened. The longest such period was
> 25.6 s. That is not a vanilla kernel. I have not checked whether chkdsk
> brings the files back.
>
> The script puts 300 files into a new folder, unmounts, mounts again,
> adds 600 files, and copies the image every 1.7 s. A copy is the disk as
> a power failure would leave it. On ntfs-next 8f2594c03330, in copies 3
> to 5, 147 of the 300 old files cannot be read, for 3 to 7 seconds. From
> copy 6 on all are back. Two runs gave the same numbers. The script first
> adds a line to 15 of the old files, so that their writeback calls
> ntfs_inode_sync_filename() after the splits, and it shortens the
> writeback times. I can send you the script, .config and dmesg.
>
> Mainline 4282ca8931bb has the same code.
>
> Baolin's patch "ntfs: flush directory index allocation in
> ntfs_dir_fsync()" [1] is about fsync() on the folder. It does not
> change the normal writeback, which is the case here.
>
> In my own copy of the driver I changed the order of these writes, and
> the script then loses no file (on kernel 7.3.0-27). That is not ported
> to ntfs-next. Would you like a patch, or do you prefer another way?
Yes, please send your patch against ntfs-next to the list. Please also
share your reproducer, so I can reproduce the issue locally.
Thanks for the detailed report!
