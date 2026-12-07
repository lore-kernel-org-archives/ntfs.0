Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609333;
	b=XCfTtfzws8HuMD/3jPoLCSCX2DMssK1HOYsoUYOTii0eofGmEMGiipxx3nyo0DAKKIFi
	 tifOsTnIzwP6ys+TVL6iMvIMJ0CkAsz0AdfEmNh6BPlJPcQI4/ZO8MHkPpHTXRRkj11dg
	 9XLvMf0/RB60/eIo77wlsdu1/doAEejiCAdbph0H43S+Fvwcyfc2YZJQa70KpO8YwJ2uK
	 15W/G4t1pdrpfsoN14RYr22QdqIO6ETEZk0A4BxQpO+swRy/tmXlwhiJDPsuyOFrKRndu
	 UrVLt0chW/6A0W7+XOWfHbYFOU+VlKNb+/xvIg4MHdNZBFyIy4n5kuimmWU32V32Rjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609333;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=30xVCm6pozpERl0pYdfSu+SvtbkTT2jgXknV+9RsN+I=;
	b=QusJRaXxc5RCjUXD5sHz6BQDxd1djRas7zzh8px1WxkQKfzyVOTkIHAQ9eBKPL7ukhA8
	 qdwIMv7iVEZO4OiPRF+5YaTus+qnFY948FIDn/VEAkpC+g5pj283jsCGFVhrka+EPd3aa
	 yhIbhNkldYlw6OMPB6citcjAsK4t9qT+fPxFNYeZGP6G2XmBLwlXknYoVcd6oiBTsRcRR
	 H3tmN4lsfJBPNTKV2QhDobphbnAx9dLiKtEZNw0GSIbFR87vZYoWQRdPdVAwVAfKZvNsC
	 NEdzHXrXeBJ1/oT4109tkCc/Tyx76ncq23NllZv9Y2uoBxIjkAQZZmmnHVKBH1nc8Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ObiM+E6N;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C8F606A31F
	for <ntfs@lists.linux.dev>; Mon,  7 Dec 2026 02:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ObiM+E6N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=30xVCm6pozpERl0pYdfSu+SvtbkTT2jgXknV+9RsN+I=;
	b=ObiM+E6NzLGDDFhiBzV9R2d40PAAcWhJ5TpIs79eKVF3Ss6tkMmWYxecU4W8lf
	ocic1onGMKA6GQRs1T5Mo4LQOmbXo4Q20ubnPi+l56BA8zEBoeDS+JEw5plMKP/l
	llLNTjJWTxFZoAI7yq7Y4kBj0Bs7T+Kfq3su9npQ6MOgk=
Received: from [IPV6:2409:8900:1ec9:162c:f79b:adf2:1f80:e4] (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3v18fFRZrEZ52Mg--.34709S2;
	Mon, 07 Dec 2026 10:08:33 +0800 (CST)
Message-ID: <2adbb918-6893-4fb0-94b8-3295785f2650@163.com>
Date: Mon, 7 Dec 2026 10:08:30 +0800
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
Subject: Re: [PATCH v5 13/13] ntfs: allocate delalloc clusters at writeback
 only for dirty folios
To: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
 Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>,
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>,
 stable@vger.kernel.org
References: <20261204-b4-ntfs-delalloc-fixes-v5-0-1cd0267df2cd@proton.me>
 <20261204-b4-ntfs-delalloc-fixes-v5-13-1cd0267df2cd@proton.me>
 <ff489dfe-9fae-4b52-aa8f-646ab5c27698@163.com>
 <179659250917.314560.10343915917186372645.b4-reply@b4>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <179659250917.314560.10343915917186372645.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v18fFRZrEZ52Mg--.34709S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxurW3AryfGr4DKF4xKFWrGrg_yoW5uw13pr
	W3tr98Jr4DKrsrAFs7Cr1DW34ruryfAr4UJa48Jr47Crn09r40yr9Ygr909w17urWfCwn7
	AF47C34xuF98A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U5nYwUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QGteGsWFSEHiQAA36



在 2026/12/7 05:28, Ernest Borowski 写道:
> Hi Baolin,
> 
> On Sat, Dec 05, 2026 at 09:42:06PM +0800, liubaolin wrote:
>> Could you help check whether this can actually happen?
> 
> Yes, it can, at every cluster size larger than the block size, which is
> the sector size.  For clusters up to a page, ntfs_writeback_cluster_end()
> does not zero at all.  For larger clusters it checks the dirty tags of
> whole folios, so a folio with one dirty block counts as dirty.  With
> clusters smaller than a folio, ntfs_writeback_run_end() stops the
> mapping at the dirty blocks, but ntfs_attr_map_cluster() still allocates
> the whole cluster.
> 
> I tested it with a debug patch that pauses ->iomap_end() after a short
> copy, while another process runs sync_file_range() and fadvise(DONTNEED)
> on the range.  The copy stops 512 bytes into the last page of the first
> cluster, or 512 bytes into the cluster with 2 KiB clusters.  On v5, once
> the write returns, fsync and drop_caches show the rest of that cluster
> with its old contents: 1536 bytes at 2 KiB clusters, 3584 bytes at 4, 16
> and 64 KiB.  512-byte clusters pass.
> 
> There is a second window.  iomap marks a folio dirty before
> ->put_folio() moves uncopied_start past the copied bytes.  If writeback
> of the previous folio runs in between, it sees this folio dirty and maps
> its cluster too.  When the copy into this folio is short, that cluster
> is not zeroed.  The debug patch also pauses ->put_folio() to hit this.
> The test is in [1] and the debug patch in [2].
> 
>> If it can, maybe the zeroing could be decided for clusters up to a
>> page as well, from the dirty blocks of the cluster instead of whole
>> folios.
>> The zeroing you added to ntfs_attr_map_cluster() in patch 12 seems
>> like a good place for that.
> 
> Agreed on the zeroing in ntfs_attr_map_cluster().  I would decide it from
> the uncopied range that patch 13 already records, though.  iomap does not
> show a filesystem the dirty blocks of other folios, and the range also
> closes the second window.  ->put_folio() already moves uncopied_start
> past the copied bytes, and ->iomap_end() clears the range only after
> patch 10's zeroing.  ntfs_writeback_run_end() would check the range at
> every cluster size, not only below the folio size:
> 
> - a mapping that starts before the cluster holding uncopied_start stops
>    at that cluster;
> - if uncopied_start is inside that cluster, past its start, a mapping
>    that starts in that cluster covers only that cluster.  It sets
>    NTFS_IOMAP_FLAGS_ZERO_NEW when the cluster is larger than a block and
>    starts below initialized_size.
> 
> Without the first rule, the second window still fails at 4 KiB clusters.
> 
> After a copy of whole folios, uncopied_start is on a folio boundary.  So
> with clusters up to a page, writeback zeroes a cluster only while the
> copy is inside it.  That happens after a short copy, or before the first
> copy of a write that starts inside a cluster.  With the change, the test
> passes at all five cluster sizes in both windows.  I'll fold it into
> patch 13 for v6.
> 
> Thanks for finding this.
> 
> Ernest
> 
> [1] https://github.com/xerrni/linux-ntfs/blob/master/tests/short_copy_wb_drop.c
> [2] https://github.com/xerrni/linux-ntfs/blob/master/patches/debug-short-copy-delay.diff

Hi Ernest, 
  
  
  

    Thanks for confirming this.
    I will take another look when you send v6. 
  

  
  

Thanks, 
  

Baolin.

