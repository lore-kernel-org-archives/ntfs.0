Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346359;
	b=P+xebIz15Tt2EMwu7yF6FXlxEdezcPKkdpoquw+uoZGM+0xyUWFr/AfkBgInj0WKJUjZ
	 rkrwcKt0BD6y1HPUZUqBWOUXc/lR9x+TaVu04Zutr6uSCgynqxW3yhAuqGhVhrjfpaZc/
	 eDp9Ro7APN9/0dubGcyy7h7hwjpVZI3cQKRW+b6MxMfp3fiuDgIAGTi2Gj/49+m6cupGT
	 6jJV8JiCvn5qiLSYutFcwR2PpL7DtF/oD2gpiVE0+ONdvnf92L9LS6neteQdeLDiGviGa
	 1ct99vSLkVHpXxgy1GU1oLLL8p2GMEnVaCw6kwK25Cia4jt6tOXoTenBaa2tN6uNpxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WcSyvFCnz+JQrKoLf9yoiRKGxcNHCXmL45OLmKcUbi4=;
	b=DZn0EZPkG4x2KS6gqrz5RFi9+C9kkhRqQxEiODXJuurml5bQxV780jvaZoa5zqmsMSdn
	 uQ3zhmTr8QTut7E05iQf3rw9P7tSzzNJW8aQeqWGfjeCJ55DuZfnDZFYvXCqfOlogEIKi
	 iacGtscKUqxdu/N6l6m2C/c+/6IPr6N4h+bAZAIdXfdWapp9nR9C+dtH8S7pK0VdwmNSf
	 ARbGqT/vH7p9oJPQEbu/TJtTYB2FK54WBTNtvC4U6EnLekhUXvzKmgDbSZubUIjeNwgD+
	 7KhUGC6J0fS1zafaq8Wcjv7mFtUeko5BVi1GCuKF6jamd+D81inoeeBWmPfgxlTHj4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GuMY+F8e;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55403606A32C
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 01:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55403606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GuMY+F8e
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a594d313a3so68983b3a.1
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 17:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346359; x=1796951159; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WcSyvFCnz+JQrKoLf9yoiRKGxcNHCXmL45OLmKcUbi4=;
        b=GuMY+F8ecuckv76Zkse3KdsRuzl7JeALRV8Pt4NvRJn1N6wq7+wuBJ+LMVMYQExhJA
         Dr4N7fVnzlMABcQsHXpK2j0td9ZGXM6bxoB31GuUzBhGXoVcV2UJR5FLf9OOaK0ZiEPb
         CBdpkxiOA4Qpw6VTmqWgBwFvh1YT+CUhiv4e1cvhngSpepasTdiqHOnq/VzHb+A0rWgu
         MIGJ1w0EdJm3NbYhqvkI/ZY7T937fMM3bnNg/Fc/KoDMoIOpUxlA0y6QAfzvqNIQ76f0
         Sd1XpPtcckX3FPOifZ2Sn9BAm9NZZYATHtMlXQZe3BqWdF+A0f1ybR1H1Ss16ybP/bkG
         gSjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346359; x=1796951159;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WcSyvFCnz+JQrKoLf9yoiRKGxcNHCXmL45OLmKcUbi4=;
        b=Hr9a+SvcuSqEN6nLa7uJ4OTsl7vzSHg1tmqoBhvjElc5bTBBCfP1BqvOL+OuhFWic3
         QObCR2TkQVRfWoHscQLC0JtmzBvJubkvJEHR8K/iX4lEBSt54gbXKkBxoDNo/bNK3gyQ
         EQE0GuNi2qqYTEVzkkAZ8elbfO0Wdh1O2nPXxtsHnyXUsAq6qO6mmiSIZfs70acxT2TB
         dxYR2iqrXHZLUorA0fsFkmOINdHxpZsCriE2ErUtJ/clbdoNC2LyUD4+WZx9MOeOtNA2
         9115vPn0MEdbvyL3HimK9sD927MoU5ivoPuiRaz2IJwafE7Uh+wX7DPWTtlTe52bT/25
         Cyyw==
X-Forwarded-Encrypted: i=1; AL+hErGpwBxAYK8QHs7vSER2ik5Doup2WSJAhmpQU13IEo1r0D/gulD0PllbezlSPF1lFsIePsnO@lists.linux.dev
X-Gm-Message-State: APuU4Z8KqppMe+RN1kuxpoyHlFGzpHViy+exXXqupFvMczS426AlKxqp
	dEzRGyK8cdpJZyznt9C4IYdN2uL1frG+T+HWivC1gKBDsk8i8UbA/dZw
X-Gm-Gg: AZFdTZea/psD3L+RZ19ibJDHPFpSfXyzoG3zPgKZyzoU+FltrqLVcjdH0kiavZXW4ro
	ck/GmeBeVwyYuWQbBbZFaI/qcCas1baBn7xdOLlDyV8/Q3Yg++/AKEEbakzYlh8cexNqyD37CX5
	QJnQYAfmjP0TApoE6NxlMElSZGIzps+Ps4KRA1j/5BCM7d2AIKEG9DPAKux7bacWKOSw4C40cbV
	zzJwHLYZWOvx6RZ9kf2t3d8PGrZfQRx9ssXTkbwTS+/d2r13FAB9AbnAgSLmQ1SmJBANiBiJPp9
	CaypwEUBgAsboidD8QNlf/BxsYX3f4gGtIqBA8eFOmxhkBdIFCBRvFaCnkH4CQOi+bDjcZGKXIW
	xOvthMhP9CnKh+Vj7LipE4xSGxeS7I3lWmeWnEAoJ/iVEUFIqOJSZT2QSQuIX1wV37+BL1Lia2M
	8Mi91cuAcUTGMAjVGhjarxJ9KDXxobdHhRmoE0ZQPJL920M92bqRFhPWjcxJqbDwCrl+Uq/OnIT
	YC+TbugS2WzwdlqhiuCeGR2KPcAtlXIrmETIHyHYF8pIyv3Gi3K8CogPAklwscv9+k7+YFGyuGt
	XDQlBIlfiPh/ycWXVw==
X-Received: by 2002:a17:90b:57ce:b0:3b3:fe22:2745 with SMTP id 98e67ed59e1d1-3b5e0684d50mr290407a91.45.1796346358575;
        Thu, 03 Dec 2026 17:05:58 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d78d88sm6836735a91.13.2026.12.03.17.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 17:05:57 -0800 (PST)
Date: Fri, 4 Dec 2026 10:05:55 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Baolin Liu <liubaolin12138@163.com>,
	Christian Brauner <brauner@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v4 10/11] ntfs: zero the rest of a new cluster after a
 short buffered write
Message-ID: <axIR80g42pw0ZB7C@hyunchul-PC02>
References: <20261201-b4-ntfs-delalloc-fixes-v4-0-e5dd6f77016a@proton.me>
 <20261201-b4-ntfs-delalloc-fixes-v4-10-e5dd6f77016a@proton.me>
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
In-Reply-To: <20261201-b4-ntfs-delalloc-fixes-v4-10-e5dd6f77016a@proton.me>

Hi Ernest,

> +/*
> + * Make writeback write all of [start, end), the rest of a cluster that was a
> + * hole and that a short buffered write filled only in part.  Folios in the
> + * page cache keep their contents (the zeroes __iomap_write_begin() put
> + * there, or data an mmap write added meanwhile), and only their blocks in
> + * the range are dirtied: other clean blocks of the folio may be holes, or
> + * delalloc clusters the write did not reach, which the caller punches out.
> + * The rest of the range is zeroed only while the cluster is still delalloc:
> + * once a write fault or writeback has allocated it, what an mmap write put
> + * there since may be on the disk only, and zeroing the page cache would
> + * overwrite it.  The caller holds the invalidate lock.
> + */
> +static int ntfs_dirty_cluster_tail(struct inode *inode, loff_t start,
> +				   loff_t end)
> +{
> +	struct folio *folio;
> +	loff_t next;
> +	int err = 0;
> +
> +	lockdep_assert_held_write(&inode->i_mapping->invalidate_lock);
> +	while (!err && start < end) {
> +		folio = filemap_lock_folio(inode->i_mapping,
> +					   start >> PAGE_SHIFT);
> +		if (IS_ERR(folio)) {
> +			next = min_t(loff_t, round_up(start + 1, PAGE_SIZE),
> +				     end);
> +			if (ntfs_pos_is_delalloc(inode, start))
> +				err = ntfs_zero_range_unkillable(inode, start,
> +								 next - start);
> +		} else {
> +			bool uptodate = folio_test_uptodate(folio);
> +			size_t off = offset_in_folio(folio, start);
> +
> +			next = min_t(loff_t, folio_pos(folio) +
> +				     folio_size(folio), end);
> +			if (uptodate)
> +				iomap_dirty_folio_range(folio, off,
> +							next - start);

Instead of marking this range dirty directly, how about zeroing it with
iomap_zero_range()? __iomap_write_end() marks exactly the zeroed range
dirty.

    if (ntfs_pos_is_delalloc(inode, start)) {
        ntfs_zero_range_unkillable(...)
	continue;
    }

    folio = filemap_lock_folio(...)
    if (IS_ERR(folio))
        continue;
    if (folio_test_uptodate(folio))
        folio_mark_dirty(folio);
    ...


> +			folio_unlock(folio);
> +			folio_put(folio);
> +			if (!uptodate && ntfs_pos_is_delalloc(inode, start))
> +				err = ntfs_zero_range_unkillable(inode, start,
> +								 next - start);
> +		}
> +		start = next;
> +	}
> +	return err;
> +}
> +
-- 
Thanks,
Hyunchul
