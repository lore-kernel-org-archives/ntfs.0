Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796260738;
	b=vWk9mpDvZIJSJp6Jw8xUDLCWiM7B7B0G99idu6sbIUt5MPT3Y8thRcGx9Lic3seiu94N
	 1Aj8gYp0Es560F17P8L2JmvIqFWSk9Q0/EW+4on4plQc/coAvxzd1hs06bM36YbG8CS0P
	 oSgaviuQuLjyzcl24gnqgGjJXyNoBP0HTXbRxeV+kYTHNU+IFz8swKTdCKjU4meMZtKQV
	 +10zaqVGsn2ciZ5Jgy3zfTL+OhhrBqrVtQYcKk7vohxlmcZVbP7QqgP0k2vRvZSbLWc8B
	 ZakSp9UwWX53ctGpvup6nIthMFBeYBBQIWiQT7perkwVfDz27gWRd4DjvZEWgl9Kbng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6uQlCZg3DytyUOX639zlc5+5OBwYw9RseSTf4UQFJf0=;
	b=FCvd7Uq7b5QNwCGhnB2ufsO3hHje1HWSiPKi1O5X4fdNafRwZkBFAvAI6ydnQQwSV65f
	 rJ+xDp9kIu5UhKOXTiQWSZiA9OTs0W+TonXJa3A1/tI2x8bCqQP3wDiBmjbNfVvlbqs/9
	 OtLiMn1XMdq4hutxDAs11r9rc0L0OJ/7R4/hq5Ts5gATOF09vDuNih4sB3oVHCMCLiRhx
	 NA55186+4jy4FrwiQf9U6JlVhiogUeo3Rb8swrlycWnnup22dWEGd/VJIA0AmXd/WjFHi
	 icUTuJCy7q2aPKhCSFCn9nwcX9eRmSjxwbjw0EqkJCaw1wO5UjfNkDjGW/R7F3iIotQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T/Z9tObe";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3522606A32C
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 01:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3522606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/Z9tObe
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso19237215eec.1
        for <ntfs@lists.linux.dev>; Wed, 02 Dec 2026 17:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796260737; x=1796865537; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6uQlCZg3DytyUOX639zlc5+5OBwYw9RseSTf4UQFJf0=;
        b=T/Z9tObe/Q220hIpLo/fqt/rYpiLx6I9o6896ZYh20BlLffUX+3nYJXDZg7GKAJMlM
         rRpC2jKsUXJ/xi7YlGXUHLLsWaDPBAVNFFjwqTkEOqMd7muW52PX8QyIgIA+Gr9AHJgy
         ycpQhd2b46kHhUF965C4ah/lkl+lsdzslzr2z3hrXfBdQ56YlLCqlB0aKgjk8bV6JXDy
         aHZTtHGt2Vzyzz8M9OBKrUnk1k/U9BprLdU/p/dQXlUJRNfhWbWVnA52uJWoEk5x3lQ+
         Eu4gaCtlz5twlA1uoUi2LKJJFlGad6ILXTwrG0HhNe0LnQ0JR2+nKSn5rNzNU1b2uIZ7
         tYog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796260737; x=1796865537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uQlCZg3DytyUOX639zlc5+5OBwYw9RseSTf4UQFJf0=;
        b=Ba9m+18MZuG2BM0SIn4ugnPmB6LXDfw6r+GoaijTr2vjd7xhSck4eDYOrBx/YO4wwn
         dOZn39D5AkhEYv8SUSlwTTNRTbobRlmri2WHOQoGh4pH9tJsSykXNIbgfSrnTrZp3479
         zbvFpxPpXbwfMiUFiw7sNk73xgg6ak7OqeSJBSzJVNZzm9lZagwYxjnBPluw03GoR5KA
         NngROvfOFZhoJnCAXArLuKs7CvfysjEfCSueYLY4mRPJx4PpU3iI1Li/38gZBVITbyut
         Ljd/kJ8CFevKaU4zcWq9C8NIiAnvn8cJ/ISuQK3RuQ6mMz16xPBkBjPQ0TEwyY2mYsoZ
         mrsA==
X-Forwarded-Encrypted: i=1; AL+hErEC5YXqzNbp8MA2PQaZrQrnAaClVwAmZWo6WbBzAevhXvCdf2T1VjdWzSoCHMsjTRAg2rTk@lists.linux.dev
X-Gm-Message-State: APuU4Z+nZHdrgxvriCtHD5THFbSJ6ywbSNez6RG/9K+5BLZg+01RPW6O
	XMfcYuZa/4N8v2Peufk8rJ7XtLS8EczfijMmJReRfMU0pyJFvb5PQIX6
X-Gm-Gg: AZFdTZdEbk7u+xy86xCA5ePKhA/kC/Ny5xQSf9Xn5h/42CMfriugJaPbx07boFOSZdm
	Te8db5e5adw5L7yQbFtBAMmQmaPHdtvvcOPNXrQgmvaN/GaG+B9NIWjR7g1lhW2uM7TO8fCjNIW
	Oth8iYHMMkJQF5ZAOmtQbD99H2rn/V0MRcTVmim6db623452esvhMM6bFMfY+VO04wbxcxukDcG
	SwkJjNY6vBr962+FnhZJiO7gx9Rz1CJJvdS7FU+2IFLGsBj69eMcK1CaEL9JswEbXo+p9f1rl7x
	Jb2qwdJVL6vsIq2zeXAGkDdKNu7ctyiAPxfC1GFWuJv42cw/Iq4dRDYeZYL+QiT9/qiBeSS/HVf
	ggMNKVsTrVD3dgbb9xA4eIK+aUHUOhJdD8nn+SDtXrn/MKx/WsKW5OgsigEM9EW+P6uSSBMsyJP
	wM27ljfzJnJihBe3WDFDumEm3wZoWPhh8/8rDJj61LOCHuY/ICgNo7DgdVNBd+9EHB+LmbZaWLc
	tA5oeNIO7cJfXq5H78Dz4LMmnkUyzWUwSA9X9pLecnxqwfbSRAgkAQ5hGOdtHOg1A3JR/QPoq2T
	pSZm7N/HAqiQtn76WG8hq4ja4sd8qVIALYjck8E=
X-Received: by 2002:a05:7300:d509:b0:385:ac93:91f4 with SMTP id 5a478bee46e88-385ac939fc3mr53264158eec.26.1796260736676;
        Wed, 02 Dec 2026 17:18:56 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm128967690eec.6.2026.12.02.17.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:18:55 -0800 (PST)
Date: Thu, 3 Dec 2026 10:18:53 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com,
	ernest.borowski.git@proton.me, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, zhanxusheng@xiaomi.com,
	syzbot@syzkaller.appspotmail.com, stable@vger.kernel.org
Subject: Re: [PATCH] ntfs: map a read past the end of the runlist as a hole
Message-ID: <axDDfVgUEmSoO1Te@hyunchul-PC02>
References: <20261202072445.1975205-1-zhanxusheng1024@gmail.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202072445.1975205-1-zhanxusheng1024@gmail.com>

On Wed, Dec 02, 2026 at 03:24:45PM +0800, Zhan Xusheng wrote:
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
> 
> ntfs_read_iomap_begin_non_resident() maps at most the rest of the run
> holding the offset.  At or past the allocated size,
> ntfs_attr_vcn_to_rl() returns the end of the runlist, whose length is 0,
> so the rest of the run comes out negative and is returned as the length
> of the mapping:
> 
>   WARNING: fs/iomap/iter.c:39 at iomap_iter
>    iomap_readahead
>    ntfs_readahead
>    read_pages
>    page_cache_ra_unbounded
>    do_page_cache_ra
>    page_cache_ra_order
>    filemap_fault
> 
> Readahead gets there when the file shrinks after the readahead window
> was sized from i_size.  "ntfs: trim the sizes after a short write"
> makes that easy to hit: a write that runs out of space is rolled back
> to what it wrote while a MAP_POPULATE mmap() of the file faults it in.
> 
> Map the range past the end of the runlist as a hole.
> 
> Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
> Tested-by: syzbot@syzkaller.appspotmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
 
-- 
Thanks,
Hyunchul
