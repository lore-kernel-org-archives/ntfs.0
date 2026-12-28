Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798419703;
	b=NUMl1K0U+gwqo4lYvacsCiHoEky0s2LIerdpxcxrY4C27exyoPot4ZqijNdHdEnya3kB
	 qwG1D4fxKp0IqwYbjZXRfN7ZehtZlfDJVqA+seWf8Qe0cZ4RAiKIO0M4trHizmmBxt+Gt
	 0Ko3ovVHOK5nkHi/SKcDuIX9ehNMcN1abuxDacximTr84ViygOxZOZKBXgZnnFmVZpP+0
	 YrNwsr0oscbcNKAisRuPzaeoylLPwkviygmILFdrou6OY/ts0C4Z2XGf3/qI13Wb/L8P2
	 C6rWIxRGw1M3O6uED5KgQqh3TJZQlOUU5kzHyDu1dVHqCwEHbSejuTSR0Ase+0xX1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798419703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NaxUoMEmBKOX+V68fwHa1DXCJqTKeA3Cc3aZ9x0ZL5A=;
	b=H3KpCzktZI1wgwm22n949wpYniQFq/uruhNkX4F/w2aQHvvEy23jCg3JO/MNGCDM+bYk
	 MNUKpApjutF3tJhIp9746lyfO2D/edHlqNV6ALi7jSx9P5IE1pG+LrgTcFfkBhEnmRs3K
	 GuNT0w+cbi/snVv3NR6y+egmYLRHhSw9DfnDfsU1WGnkBk1KyXKj0rIn9eBaHSeQt717L
	 m4wPBxE8UPegngP26AYHUZU1mWnJqYuoQ+kuxcSuBf7ORtJHvXAYwCPQV4naI7kdlNjQx
	 iySF53Gbv78jh9CdyeZvHaKMNmY7a9WFiyCUMtMh9Jwc3U46wCI1Ebw8zkP+o9FT6rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBdyPis9;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A29606A31F
	for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 01:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBdyPis9
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso1726114a91.3
        for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 17:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798419702; x=1799024502; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NaxUoMEmBKOX+V68fwHa1DXCJqTKeA3Cc3aZ9x0ZL5A=;
        b=cBdyPis9KxEJzk1myfxF/4KahLogiEXNbya4a2eDFtJw1EhktiUrYYt27kK8D8poHf
         yIJsOR1tvMDvEf7XnShuA8eFlHiDFrlFxRffsOckQsWOaftPBvfS1CItbociXShh4PlQ
         rhxKvJJ1mmMDNMZKAJmck2RexI/E1n92oPSvG/fZ/EmVLTHyUn6LH8VQjgpITg+huo2o
         /K5YpuGsxZtKwrctNRZ9fYNBP8mDtOjJ3ShiFTlj892YKjb7G7uiHTgcLKlTfAAmAzaJ
         kDHfIKVsbQRhTsdypEt4lrugtvz9eFipfyipRjK48K6AZASlTKIwKWOHm+xKTeMCB4SA
         ZXJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798419702; x=1799024502;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NaxUoMEmBKOX+V68fwHa1DXCJqTKeA3Cc3aZ9x0ZL5A=;
        b=1k50X0i/buMEbYxNBmsTQTr89UyZ8dIpkwAYHMdkKh9xlNDjp+V3ChlSDGU1NrhmiF
         HFcssyIehGOqowMdgaWGC7It+xutH2uoZtXMUwQddfk+56hHR91oL3bFOQn8+paDCDXS
         9wA3ddHuHO942mFImM3PqAOfT8uKhm/k4OooAiWExxOIjJqPsvPKe1ojHE6goq0imDfB
         /kEZ3OAmHV/TJpQ+D3oXmvYg8OYcce0tdTfjmvqI5csisKD4qWL3UYA8M+yqyRHarPov
         0aEUL297sLgIdKvYM6HZzHSjdYbaWUda1hazKAjoDpTeulPAE+vFyC8SZxnGSVMbOoUR
         17Pw==
X-Gm-Message-State: AB4q+uHVEvQoEZSEQOaBEU4OaOTvqUcVYY1js93ublmuiPfoeUaNHjsv
	g5uJugO+2uQodu+hKybHURqDDSfQqZjLzgGcbIi/5yq/MGJqaQxzzIDo
X-Gm-Gg: AZFdTZe00cnQesAZCt9SdC65EqfUR5XeZmJYo+Df/5SxiHhyeJcl8Ee2P4p/uSFYLBl
	/DIloWh7++ypeYG2VclKY4udcuF/eF1pEz+B7yPEJLtmZefHo1JJ7TAYpYzyN93yRP2qVmwuf7m
	ZWeRZsIN8rs8qIWe2jAQkW+UVnlX8QP0RS/Mqhm/YGR0tWYM/xGCu/9cAvYzqVSHzS9RCIyqVU9
	uvB1LVkW/vGnAd38RS7b8kHAFefhfp4cYMnKMrowyQ/TN4DB6BrLYAqPf+y1iEjGUIUPGyfWqpX
	Byl62LijBs66YsiaAQaWaBuBR5rgUo00K7CUUo8UfPH7C317A3bllLHZNvIYxczdsI1cIMd1t/W
	RozhKcuacpqIoD2Y3hmxP/YqF0KF8UB28XA4phrtEsqUnVSqTcxVBBltXHoHfDLaOcBcWQiItd2
	ejTuN5+V7Mm4967UiQbdnzyTDVu/6M51cOIxNtw6tNMgYTnX8JFNTZ0Qb7BQNKQRhANLAWQa56z
	oKdBpmnU6xEFDflkgK5O4XO1FVxAPjjyp9OaPlvlIncDqjrOtlo+71ElgLaED4qxWUwpZBax0JR
	Zk7L93J1hh5KxD/De0Sn+eqsvpftFRwlWwZhQ758G7S+jbWaYNGquZ8qwWaTE96IcWjU5HN8WbK
	kPqr/
X-Received: by 2002:a17:90b:442d:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3bbbaea03e0mr15308119a91.5.1798419701856;
        Sun, 27 Dec 2026 17:01:41 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm1537321a91.12.2026.12.27.17.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:01:40 -0800 (PST)
Date: Mon, 28 Dec 2026 10:01:35 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Zhu Tianhao <zhutianhao75@hotmail.com>
Cc: ntfs@lists.linux.dev
Subject: Re: [PATCH v2] fs/ntfs: fix invalid name_offset when an attribute
 becomes sparse
Message-ID: <azG072aYCeh77-py@hyunchul-PC01>
References: <SY0P300MB03126F449BD4183EE99C4944DE26A@SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SY0P300MB03126F449BD4183EE99C4944DE26A@SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM>

On Thu, Dec 24, 2026 at 10:53:42PM +0800, Zhu Tianhao wrote:
> ntfs_attr_update_meta() converts an attribute between plain and sparse
> layout by shifting name_offset and mapping_pairs_offset by 8 bytes (the
> size of compressed_size).  The shift is relative: it assumes name_offset
> already equals the size of the non-resident header, as written by
> ntfs_non_resident_attr_record_add() (0x40 plain / 0x48 sparse).
> 
> That assumption does not hold for attributes created by Windows, which
> writes name_offset = 0 for unnamed non-resident attributes.  An unnamed
> attribute has name_length == 0, so the memmove() is a no-op, but the
> unconditional name_offset += 8 still runs and writes 0x8 -- an offset
> that points inside the non-resident header.  mapping_pairs_offset is
> correctly moved from 0x40 to 0x48, so the Linux driver reads the runlist
> fine and reports no error, while Windows chkdsk rejects the attribute:
> 
>   Attribute name of type 0x80 and instance tag 0x3 has a conflict in its
>   mapping pairs. The attribute name offset is 0x8, length is 0x0, and the
>   mapping pairs offset is 0x48.
> 
> chkdsk then deletes the $DATA attribute, clears the stale sparse flag in
> $STANDARD_INFORMATION and inserts an empty $DATA attribute, which makes
> the file size collapse to zero even though all data clusters are intact.
> 
> Note that ntfs_non_resident_attr_value_is_valid() (a83e82b0ec3a, "ntfs:
> validate non-resident attribute offsets") deliberately validates
> name_offset only when name_length is non-zero, because name_offset = 0 is
> valid for an unnamed attribute.  ntfs_attr_update_meta() contradicts that
> convention by shifting name_offset unconditionally; the reverse direction
> already avoids the underflow with "if (name_offset >= 8)".
> 
> Reproducer:
>   1. In Windows, create a plain (non-sparse) file on the volume; Windows
>      writes name_offset = 0 for the unnamed $DATA attribute.
>   2. Boot Linux and punch a hole in the file with
>      `fallocate -p -o 0 -l 32M <file>` so its runlist becomes sparse.
>   3. Reboot to Windows and run chkdsk (scan only).
>   Dump of the $DATA attribute shows name_offset = 0x8, mp_ofs = 0x48
>   and flags = ATTR_IS_SPARSE, while the runlist remains self-consistent.
> 
> Keep the existing name_offset when it is 0 (Windows layout) and only
> shift it for the layouts where it actually points to a name or to the
> end of the header.  The memmove() of the name needs no change: with
> name_length == 0 it already copies zero bytes.
> mapping_pairs_offset still has to move by exactly 8 bytes, since the
> compressed_size field appears at 0x40 and the runlist must start at
> 0x48; this keeps the "length - mapping_pairs_offset == 8" space check and
> ntfs_attr_record_move_away(ctx, 8) valid, so no space-budget changes are
> needed.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Assisted-by: WorkBuddy:Hunyuan Hy
> Signed-off-by: Zhu Tianhao <zhutianhao75@hotmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
 
--
Thanks,
Hyunchul Lee
