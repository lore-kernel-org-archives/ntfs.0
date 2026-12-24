Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078403;
	b=nkWjQF63WBT0axZd4gQnPjQMR9rAbzhxlEAnBti3LAbx3No9lxxVQL3KS6mdQl2tELs1
	 0c1p+ZzaGHemq+nOEy+XxBufzzPTBRwKNr+D9Eq6ldh+XSavIkuofaHoIDf3K2w0wmB9b
	 +q39PDrlcAP9ZEsMs0FGI41dWJtdiBx9y+kVdQFb91KcJ4eJWjs4zZzfXHBwARuN1sLxT
	 CJwnI9d59NIKyOZCeJhPfzLz15xyKrD5CMiZoEMTtjZjwH9P9y9e9EMR6nfE5+m22wc61
	 fPLABI+q47zU7idNqjYT+aDakJHLDT7XCzeVF10FPU8YeIeXUTo12px1sd37KdjSp1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uQ67VTeqTFNlN+bw5wMsJ8lXG7DC8axQzsZ8M2Vf2w4=;
	b=bBV0nnhDryLbgA9CqiT3cPi4HfFQbyWE22qXCvyIdl6KehLHpmPyV2rlEiaQ0L8goMCW
	 pufl2XbT8DVWAmxto28kfwALD9QdBHEztO1U0kkNyDRmfXz1m/rCrMxST5TMn7jfQ8sBF
	 sgLFCJzQ8lpoyUtpWwltGJr+5vZ241B7TG7PQjhqolEeryn8qiFfaTEXyr4rrIaVZ3ppR
	 fVQhVHgKZyaQILOdmXYjYDax2XyFVJSVjsxJewjlV687PVtPf97iEkET+IP5ZM76TochH
	 mzeyqPnyasZXShE1G0tz6r/I5W9x/jWlXVkVYAgud5lqKiDtg4rSSxsuXgsO1V8B9aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4B9gfL6;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76893606A334
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 02:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76893606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4B9gfL6
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f71743cfafso15501455ad.1
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 18:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078403; x=1798683203; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uQ67VTeqTFNlN+bw5wMsJ8lXG7DC8axQzsZ8M2Vf2w4=;
        b=b4B9gfL6xJm+KXQtVSMvKi+pCeU9a61lfUJ6p3s0UIR5VIV72k+YrHBKEr01P90Xhy
         1blXNdRV9/wt5IxdTKvXYpB/VJplgHbYiJy50f9R5Q1/p98J+X4A8HMo8iZb0kvlEUW5
         ktuanShITdiZI8BeWcvs7yJypabY8SpuVgFSnqvcCvenCbGMDfgIIh7q6M+JFaMI3Wow
         2F940SJU8NiEFbC5BJ1nOSbS0JY7a0qJoT4qWkjZUiySSbEF1KreaLGHuseaXRzHvg0F
         R/Vs/NAFppq73zGajuQ+ogAplvXTxXa/UBbmY65PGZxbIOOSdRvwTaZONyT639XgcFlY
         erDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078403; x=1798683203;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQ67VTeqTFNlN+bw5wMsJ8lXG7DC8axQzsZ8M2Vf2w4=;
        b=XRfvAezP+VZv5yLOrQlWGxrj/AkLe2/0OFyiTI148YVwXfwEvyKs8E+xzPmcsZFFQA
         /dtON/pFPD6jhbsK5e9ilzr+9hB4sNjLU1MVVerx8Z8cdwAs7KFK98jlUnvVKrp/eO91
         RjGh6U+C4LLJxM/JmtG4av3Y7lcCMCiiwvMt6Ho6sbD/wL1h6L0E8e+EFXSpP1ZWK77A
         rHjtGD9Mrag/iEoQL5fcPa/+3soTVK6MPeVDTK+X8AWATUHsqhCVAhfYQMYnDwTysp1r
         6OrWUExliY6u/fgbhr3zplIcJKCPALs+FhwQqbZohditQvp6xq4wSYREvzKnLn8WGIgl
         2ikg==
X-Forwarded-Encrypted: i=1; AL+hErHksL5kJL0YJpaZ4ouavxjqg0dLF+H7loGfM6CEYHZwQEjbdGLxCq/pNIhRTB13Ldcr4suW@lists.linux.dev
X-Gm-Message-State: AB4q+uHQHcHg0aR/Go4DNeekLHe5ViGOp7CA59+nytHMsBqpTCBxgwu5
	156bl1aVNRBj0TS19Vv9Gi7tsyuxBjNVVhU+9e5kVSkJDov+3PWh4wI5
X-Gm-Gg: AZFdTZdRX3yOezNC2UrgA4eyqn2n/TSKMH12CTYOrrRF699Q92StAwJUqnOI+LrCwOZ
	vPJY/UNSbs/LmL1Hzf2SAgUl+9vBjnGnsc9Mr2AEHcbIs0EvBUsLPvutlnQPsuHbLmpShQj/irT
	vcQbceqYbPCTVbRG5f6rVcB6pRK2AJ9avxE0agG93HSP/Fq3S3KmphdikcnN6qXK2fzWFhjuXlP
	+3SUAHuOkgSAVesZ90tE+pTapeGMjGd6PNdkd4EliOMt5bviXnAMwSRv7Z+TJxSgn1qugKONv+4
	u3JqkkI90UF3BXgqRluzcMMBdpYNdL4UbmWsVeC+9w3/OEp42NsOC53yPfhn0ySvDUxowsXM7Vd
	VTlPGdBJJho5MR15O3vs51HUgyuAlobMkJFYog4vJo6FZlVgTcDH708BcUvKEj9/627KGMwwenw
	vV/OSE+/AlhhSP7gjW3w5mhQKpsBGz6LQ8HBaTOo3YSwJvImQ/aznjafQZoj6qb/iSCVvXNrSN4
	C3PA2e9DLp1LdRfDmpo3KPi8EiUFW0JysF8wrViNJsyo8zMYrmV/9WKunhM2DqtvznTv9O2p+/c
	whMis2Ixb0YZ9yoZPaTNxrUkpRBKkOhq8XTEgsPj9AW8QcKE6zsgurxGyk61INbf94FTF1NVHFs
	2S38xlfO7Rcb0FpZa+IZULjTOZA==
X-Received: by 2002:a17:903:19cf:b0:2ef:dc42:10a9 with SMTP id d9443c01a7336-2f771d48158mr66414565ad.7.1798078402816;
        Wed, 23 Dec 2026 18:13:22 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm32634625ad.32.2026.12.23.18.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:13:21 -0800 (PST)
Date: Thu, 24 Dec 2026 11:13:18 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Rich V <rich.varone271@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: accept inodes whose link count is above their
 number of names
Message-ID: <ayx_vptkFPxCH0HR@hyunchul-PC01>
References: <20261213025856.1980788-1-rich.varone271@gmail.com>
 <ax-Lnuo15od1ZhmW@hyunchul-PC01>
 <CAHmmf9jAu36gLXsyOTBeP9Sk0dDMXTnyy+gEXJ0CbVMNh96q5Q@mail.gmail.com>
 <aynQX_LQZIH3EqfF@hyunchul-PC01>
 <CAHmmf9jkJjacHrzNDG8R3f1aZdY_rqrbjTycjrqJYOnh0WRHGw@mail.gmail.com>
 <ayoNzHW6jXjBknwp@hyunchul-PC01>
 <CAHmmf9ihQ=dobxaBiDCg1q4XOaSM7moAXFXKnqn_VDbvbhU2pw@mail.gmail.com>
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
In-Reply-To: <CAHmmf9ihQ=dobxaBiDCg1q4XOaSM7moAXFXKnqn_VDbvbhU2pw@mail.gmail.com>

On Tue, Dec 22, 2026 at 04:58:43AM -0500, Rich V wrote:
> Hi Hyunchul,
> 
> I tested this on Windows 11 Pro (10.0.26300.9711), with small NTFS
> volumes that have files with a wrong link count (one too high, one too
> low) and a control group with correct counts.
> 
> Windows handles all of them like the control group. With a count that
> is too high, open, write, rename, add a link, delete one of two names,
> replace by rename and delete all work. With a count that is too low, I
> tested only reading and deleting: after deleting one of two names, the
> stored count is 0 and the file can still be read by the other name,
> also after a new mount. Deleting the only name of a file with link
> count 2 frees its clusters. Removing a non-empty directory with link
> count 2 fails with "The directory is not empty".
> 
> Windows reports the number of names (a DOS short name is not counted),
> not the stored link count. On disk it only adds or subtracts one, so
> the mismatch stays.
> 
> I also tested directory entries whose $FILE_NAME is missing from the
> MFT record. Windows frees the file when the last $FILE_NAME in the
> record is deleted, even if the stored link count is 2 and the other
> directory entry still exists. Opening that entry then fails with "file
> not found".
> 
> chkdsk without /f reports those directory entries as errors, but it
> reports no problems for a wrong link count alone. chkdsk /f corrects
> both, the link count without a message.
> 
> This may also explain my C: volume. The link counts were correct when
> I read them again on December 15, after autochk had run, although its
> log did not mention them.
> 
> On Linux, with the attached test disk, the driver with commit
> 43d83fe1c083 (ntfs-next of December 12, b327e561ac1e, built for 7.3.0)
> returns EIO for every file with a wrong link count. fulldir/inside.txt
> cannot be opened either, although its own link count is correct,
> because its directory has a wrong one. The check is the same in
> ntfs-next of December 19. The ntfs driver in Ubuntu's 7.3.0 kernel,
> without that commit, opens all of them, as Windows does.
> 
> So the check looks too strict to me. Would you accept a patch that
> uses the number of $FILE_NAME attributes instead of the stored link
> count, for i_nlink and for deciding when to free the file, and leaves
> the stored link count to fsck? That would replace my current patch,
> which lowers the count.

Thank for testing this on Windows.

Given your Windows test result, I agree that rejecting an inode seems
too strict. 

Since the current implementaion relies on the MFT link count in
several places, and your proposal also relies on the number of
$FILEN_NAME attributes to determine when to free the file, I see
little benefit in preserving the incorrect link count.

Would you consider adding just the link count correction to your
proposal without marking the MFT record dirty?
> 
--
Thanks,
Hyunchul Lee
