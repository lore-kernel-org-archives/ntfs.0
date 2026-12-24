Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124355;
	b=GqrOXFzyQK3138V80ZQ5uR7bfOtEv7fS06a+rq99owQLxE8ZcU74eIrSS/i1Lumo7b48
	 OpEY2FsFn9vTj/752xb3B42pXAkuwK8aiMpN+Ynj07mn4LYmAQACLsX2DiYgwP7BtE8DP
	 pVlmpimDquwj6MFZoXjurHXDpUui0JMCIu4lVHBHXazmiKeGYJlE9sjJergla4e7xN7GD
	 jDxG/8lJZbDFNiXIUhAU2zzAC3zckm+m0/K0FvvS01WiQ02End8Z6bKbbMldw7TtCEqm0
	 Zen1VDoeUVU8CK9nAbTuSHejq1Qx2gC/lAqHMh3BCU45/eV8I7qpJvHzYvd+YqMdyJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124355;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YcCigjhovkciJCfkdxIRtIOXpG4H5lQA/2Z+0UuRe8k=;
	b=XR85CKWystJaMF4DpZrUoMNUcxXHOqzyDIsWOX1hIH2/EUjj54TMwy8l1rAHhfLkSrfn
	 ytUUNuejg4/nOnEA9mddiY4V+AhjLjl/xpnyDm+/Tz+syMrJEEGY/C7AX7uSCVTHw9m32
	 2Uo5d7humj+I8knA5apfRRMrGzLpr5N2M7O86dJtOnDpe17rTQxnF2Lk1yGeLVym4xEUD
	 iI8Ng/sdq9hbtf4HQAAmClk2O3e+ND4M8Vsc3yzl4uwCkawQl+co3S5gX571Tc6y0MKqE
	 3xmsdLGsM09CRa88f9q3CpamQidT0iTmgqEOwdehUgmbyBewfr/HNlOviGMU6w42rBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HRiWrwAx;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2581C606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 14:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2581C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HRiWrwAx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=YcCigjhovkciJCfkdxIRtIOXpG4H5lQA/2Z+0UuRe8k=;
	b=HRiWrwAx7SH6rwnmOHPvUITjXlk2SZGLy9h2sKxzLTOZvuX7AMC3d6tuyaGGM8
	ihw5HJBv7dM+C580/g+uwOqAl4ItYxmaykBwcNaasNiZcMp6P8b3y+HUhy83aedn
	1vHTUUxLPteG5U1roayTjjQTb2wb6EtSC2qFVqLFUscpQ=
Message-ID: <b936a36d-c9ea-4ba9-9aa4-bc52ddd149c4@163.com>
Date: Thu, 24 Dec 2026 22:58:51 +0800
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ntfs: accept old mapping pairs in an attribute that ntfs3
 emptied
To: Namjae Jeon <linkinjeon@kernel.org>,
 Richard Varone <rich.varone271@gmail.com>
Cc: hyc.lee@gmail.com, ntfs@lists.linux.dev
References: <20261223073133.3473628-1-rich.varone271@gmail.com>
 <CAKYAXd-FTYRLBj7apXk7H7BAUWtTzFjjV5xfRVkLttk-su66aw@mail.gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <CAKYAXd-FTYRLBj7apXk7H7BAUWtTzFjjV5xfRVkLttk-su66aw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3n54sMy1r8Gx2QA--.65534S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrW8KrWUXFy7Kw1rCrW7Jwb_yoW5tF17pF
	Z3Xa1rKw4qy347G3s2gr48WFyIgrn5J3yUXFn5tr9ruF98uF1ftry0gF909F40kry8Jw4U
	ZF4UW34agas8Xa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UbYFZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Qz9yGstMyyadgAA3l



在 2026/12/24 22:31, Namjae Jeon 写道:
> On Wed, Dec 23, 2026 at 4:31 PM Richard Varone <rich.varone271@gmail.com> wrote:
>>
>> Writing to an empty file and extending it with truncate() can both fail
>> with EIO, if ntfs3 made the file empty. The kernel log then has "Corrupt
>> mapping pairs array in non-resident attribute.". Reading such a file
>> works, and so does deleting it. Deleting a named stream that ntfs3 made
>> empty fails with EIO too.
>>
>> When ntfs3 truncates a non-resident file to zero, it sets highest_vcn to
>> -1 and all sizes to zero, but leaves the old mapping pairs in the
>> attribute. It ignores them when it extends the file again.
>> ntfs_mapping_pairs_decompress() accepts a highest_vcn of -1 only if the
>> mapping pairs are empty too. Otherwise it decodes the old ones, finds more
>> clusters than highest_vcn allows, and fails.
>>
>> Treat the first extent of an attribute as empty if its highest_vcn is -1
>> and its allocated, data and initialized sizes are all zero, and do not
>> decode its mapping pairs. Their clusters are free and can belong to other
>> files by now, so they must not get into the runlist. The mapping pairs are
>> written anew when the attribute gets clusters again. If any of these sizes
>> is not zero, the mapping pairs are still decoded, and fail as before if
>> they do not match highest_vcn.
>>
>> Windows 11 (build 26300) does not accept such a file either: opening it
>> hangs, deleting it fails because the file is corrupted, and chkdsk /f
>> deletes the attribute. ntfsck from the ntfsprogs-plus git tree reports it
>> as "Empty $DATA still encodes cluster runs" and can repair it. This check
>> is not in a release yet.
>>
>> ntfs should still accept it. The attribute is empty, so there is no data
>> that a write could damage. ntfs opens and reads the file without an error,
>> so users only notice when a write fails. The file needs no repair first: a
>> write removes the old mapping pairs, and ntfsck finds no error after a
>> write or a delete. After a write, Windows 11 reads the right contents and
>> chkdsk finds no error either (4 and 64 KiB clusters). A fix for ntfs3 has
>> been posted, but it does not change files that are already on a volume.
>>
>> Tested in QEMU on x86_64 with KASAN and lockdep, on files of one and of
>> many runs and on named streams, with 4, 16 and 64 KiB clusters. Without the
>> patch, writing and extending fail with EIO, and so does deleting a named
>> stream. With it, all of this works, the contents are right after a new
>> mount, and no cluster has two owners.
>>
>> The problem was found by an AI assistant (Claude) that compared what ntfs
>> and ntfs3 write. It also wrote the fix and this message.
>>
>> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Richard Varone <rich.varone271@gmail.com>
> Applied it to #ntfs-next.
> Baolin, Let me know if you will add a reviewed-by tag.
> Thanks!

Hi Namjae,
    Yes, please add both. Richard's Windows tests answered the two
questions I had, so I am fine with the patch.
    On Linux I checked, on 4 KiB and 64 KiB clusters, that such a file
can be written to and extended and its named streams written to and
deleted.
    On Windows, Richard checked that the files read back correctly and
chkdsk finds nothing after O_TRUNC, a write or a stream write or delete.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

Thanks,
Baolin.

