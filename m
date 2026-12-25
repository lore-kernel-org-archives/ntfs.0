Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186447;
	b=q8iXBojWuJDjwv18cFwO9UX6EpSWIzJnaRbEtd8EsujaLXH6MAi3454AXWWnGtHMxGEh
	 DVCcbbXWkOTnEMNDGdW9nkt0dujIjm3yQlE9OLYOkAnuDw17uizRdBchj0j7gV+EPvU+t
	 p4kWwdrevd8zy4MG/vIhmTTOTOFfZUoKAJahDrAbiHJV19qPwNiL2G0hWKg4VO5q/m8eP
	 LofzFKS9wgvBERX0D2N5UrhRHonTopzDaTJyMBsHO8zdUzAWoxHmRcdlRlK0CJXk+UJrf
	 nyUECc6TqU4lgCQYwJub/F8LmEMSRTeczmaf4sv8PNBq6M7JB/O4GDgLCqXYnjkZqqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186447;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=qrTW0NR54bdJeyQYnYNY1mapg1zZj7on37RB/SnghXU=;
	b=P57QLmFkewREu973FOhJ3bkFde+z2yBU6X+V95rhKgFCA6hGzZ6Ef8h/gOgKJs3qdeLq
	 uHL/mPoOkHZ89t1414zTmjY4mQJiOofe9TX0D6EpIqciuQCETkpy3glvYjUwg9T1BCQA+
	 GlcqTomcLMkVC4MigMhgiTFfwfwp5Aa3n6FwAAcrEJb+o/WHv1VnlHJDJvEYviA7htyjg
	 ea+T2DmG5xSOmAdtgc/gO/5IBTHh3yKdrdoPdi4Wdlr4QLNZc8ayN2eGyfJLYaa5pzAGZ
	 PvX+IU1pFcjXHo6n9BZGw0nkmwchzHO7XewUxnyGtFXuxGVahADe5xhPhgkxz8mK+tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jpIfJlkE;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F44606A31A
	for <ntfs@lists.linux.dev>; Fri, 25 Dec 2026 08:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jpIfJlkE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=qrTW0NR54bdJeyQYnYNY1mapg1zZj7on37RB/SnghXU=;
	b=jpIfJlkER/8TyIsppg43b04DpgH/GOJF3UfKcMLklqLBWa8qdXiEcvCKSMJBWF
	RSFJY5wU9vJvwUGedepBM4Ox5HV4nGB2p8kHGWZBS7OWXrhVlBa0TqHpAVAhB63H
	sGNHXRSmEaZ777xrtrR2g6CjHB+DceE/OBthG9SjQ2SF4=
Received: from [IPV6:2409:8950:6ed:703:72fe:cbf9:848d:f482] (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD31ym_JS5rY1bHQw--.16478S2;
	Fri, 25 Dec 2026 16:13:51 +0800 (CST)
Message-ID: <f49ed2b3-c38f-48ea-a14b-71838ca24c13@163.com>
Date: Fri, 25 Dec 2026 16:13:51 +0800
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
Subject: Re: [PATCH 0/2] ntfs: refresh stale mappings across releases
To: Hongling Zeng <zenghongling@kylinos.cn>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 liubaolin@kylinos.cn, zhongling0719@126.com
References: <20261223100126.2087574-1-zenghongling@kylinos.cn>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261223100126.2087574-1-zenghongling@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD31ym_JS5rY1bHQw--.16478S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF4rtrWkKw1xKryDXw17GFg_yoW8KF47pa
	97KFW5Gr4Dtwn2vrn2kw1FqF4ru3sYgw15Jw1UK347Ars5uw17try8K3WF9r4Dur95JrWj
	va1Y9a4UuFyqv3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UTUDXUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gDfqmsuJcC0lAAA3f



在 2026/12/23 18:01, Hongling Zeng 写道:
> ntfs_writeback_range() maps a range once and keeps using that mapping
> for the folios inside it, and ntfs_read_metadata_folio() accepts a folio
> as uptodate after a read mapped before a cluster release. Neither checks
> whether the clusters behind the mapping are still the attribute's own,
> so a release that runs while a pass is in flight can leave data being
> written to, or cached from, clusters the volume has already handed out.
> 
> 1/2 counts cluster releases on the volume and keeps that count with the
> cached mapping, so that writeback remaps instead of reusing a stale one.
> 2/2 uses the same count so that a metadata read which crossed a release
> is retried rather than left in the cache. The writeback side keeps the
> count in iomap->validity_cookie, which iomap reserves for this, and
> neither patch adds a lock.
> 
> Measured on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs: 60s
> of concurrent xattr, write and fallocate load released clusters 7551
> times, remapped 1868 writeback ranges that a release had invalidated,
> and retried 3073 metadata reads that crossed a release, none of them
> reaching the retry bound. No data was lost on re-read after dropping the
> page cache and there were no lockdep or BUG reports. Each patch applies
> and builds on its own on the current ntfs-next tip, and both were
> compile-tested on x86_64 and um with W=1.
> 
> These two stand on their own. A third change, rolling back an attribute
> left extended by a failed lookup, builds on 5/5 of the size_lock series,
> so it goes out once that series is merged.
> 
> Hongling Zeng (2):
>    ntfs: don't reuse a cached writeback mapping across releases
>    ntfs: retry a metadata folio read that crossed a release
> 
>   fs/ntfs/aops.c     | 14 ++++++++++++++
>   fs/ntfs/iomap.c    |  7 ++++++-
>   fs/ntfs/lcnalloc.c |  4 ++++
>   fs/ntfs/mft.c      |  1 +
>   fs/ntfs/volume.h   |  3 +++
>   5 files changed, 28 insertions(+), 1 deletion(-)
> 
> 
> base-commit: d2faffaa16da0376ba82dd6987be0056e8d28244

Hi Hongling,
    Thanks for the series.
    The diffstat looks like it is from an earlier version: it lists 5
files with +28 -1, while the patches touch 7 files with +75 -17 (aops.c
alone is +61 -16, and bdev-io.c and ntfs.h are not listed).
    Could you update it in the next version?
    What do you think? Looking forward to your opinion.

Thanks,
Baolin.

