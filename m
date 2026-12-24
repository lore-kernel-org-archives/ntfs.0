Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079274;
	b=WVZVDuQ8Ax+TuuxVYTyXqAF5v7+HNY8GY8unaxCvovxPJLMbSxxClkKMQEB596lIO+Po
	 adecM0GEibIJaRLF04hmkMKbC9i6IeTnKit7TdnRomGGkW/barBcjqu81cEmqBCexOyRv
	 6kIJac4yFrfDctjVdRKqLeMkMUL44T7oktaynt/U8mhm5AmgNZSQTuhg1EK9w1NJ5MLpx
	 oTThMXEdSNZ34NFzvdldR35zCb2IIUNkiW9aIpZFdr/P8ir1mHrLGG4+u9nzT+L34Fo1B
	 bNbdr+ymtQ5x1DGy5mCZ7SyAWIq+1vA2jS1SYFAgDYeqKWhewi8vUmDkm45WQMlOkKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wCUGQUDwkScaEj/K6Ri+40U1lVaF5azAqLbf9S5bLrM=;
	b=LOdhqXRW7Z18FKDaGlq4HK7DKdWe+mG01OZ6LXjiardVNCr0GMFgMFZi0b0Julx84U0F
	 zH1xU9svxPQLt3g8xZypnKj7RMG5VVQOXqyDS4hz2t62mUr0YLXfZbeyiFdoELKSQewz7
	 utdSWXxDjvHmTEuy8r0/NjkRVQ6twv0VHQH//kxSJBZVSPmwL87CcZXgxSBd/19OUEaeb
	 JcsjMwxTrTd6qAw743YfMf65VhK8bwh9YVmr3cTwf+YnJqEC2iShma3Ak8WWssjGxm5Xf
	 yTzHezRoZxlSrmBXKHBfnaiYgKClp0RGTSCwpSGEsTgBr2sXzrt2Y0twSzou7lgAdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzVW1qSO;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78812606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 02:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78812606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzVW1qSO
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f59f770a06so14315545ad.1
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 18:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798079273; x=1798684073; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wCUGQUDwkScaEj/K6Ri+40U1lVaF5azAqLbf9S5bLrM=;
        b=YzVW1qSO2uy2nr/PAv6isD+VoWFsxOxDF2XTHfSjeJLAKCHTGViH7iQg5Ejva3LDgz
         0PtnGUgONkxCd5Quj1HXz+9BhZcd+juI3mtbq62jGF1YCKLtn0mrm8UK7Jb3VH4QMsd6
         0aXGAsYLEv8894+tNtU7vmGtfNl+OmrserSWCVEvNzMsj32oVQBOFAGcOI6E8dlWX9BI
         HdYxka+ADgSyjHHJ33i3Jro2NYtuROt144pkecf9XIBClcha4UHc0a40LVYg7a4hxwkh
         0Z3xTEqdw/ODFgUJr33nFUfwCHz2W7AK0sqpov9qKbyKQfR7rcFZow1HNrL4JGfshD6Z
         R/lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079273; x=1798684073;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wCUGQUDwkScaEj/K6Ri+40U1lVaF5azAqLbf9S5bLrM=;
        b=MRFmCipyvaj2/6Oo7eBkVpccNbhZVSQFQw/z/BaGuhAqSNptQEOgeBO6asnP2AX4+K
         aX8kYGSTq/d77vy8iugnw4WmrvadsBlhVYiMp1zPlOgYa6Ee4yB5k+bQmCgNqKkC7Daa
         zQORkdqhiQjGs6QuEegkpVSF4GB47qnZMaEUb8Dm2fg4bs362RXZRdK05qxrkWHvHN4P
         ZzFlz3tRy8SpLC2qG24UT31+7MylXOwJp2YeeuIg3F6hXNcJ1qnKydVxIKwYBF4JRoIg
         hrEiuGdOyQ0zGDbumAuUokcXFiuSuzV/Fh9+zKKRbwJTloKE1tZtlI356xkw7RsASTE/
         Fagg==
X-Forwarded-Encrypted: i=1; AL+hErGUXCGWqGC6qbr9t+y79uJ42I4eedfgOeHmGl9w7UtaVV3lJ8VfHllYIhj4WQuFRrlmyGSp@lists.linux.dev
X-Gm-Message-State: AB4q+uG4ACtZQB+1yU2ob1vXOFkHaRTkl8ZIhI63o69lzzTbmn7Czg46
	aXpWBeZS5LR6R//Ky9Vmpcos/dOzUDIy2ln3YT6YUrqAPPlthuMa0F/Q
X-Gm-Gg: AZFdTZcdk8J22d4NmX0rluulR/RMrbfL0XLMTN6WroWl3ZLIoHa2RQagviRAB1ScNNk
	WCncYpONAzJLA/jkB7BNC1lB7aQQXsQJQyuYsTgWB7vXSJkS8t1KURDiwkdC3Ifm9hXBmiBYph4
	f8+dbYNONDN+Vae/cuFbidSsFk967UzFLwaP5ln/bzcHWmpUxpSeWClMWw98dxI7qZ619QCCe78
	Brtxmq6AkE4oEuuz/B5qHNjFuBmJYkt79uAzOi0pMIEstAfhYGXeyDUnBPZOx3eqYGXxz+HOroI
	bmfS3hxP3lqv2O/oy7RFkBC5rTneYuvXmkykrJSrpZkVlzC/iNyvsIdwewbWUQjLECYucUpBwco
	iF+kX+QeqK9qEm7HLtgXzP3Ay1lEzJZ8nJak4rOBLxnilV7U2kT3yyh2ljMGydQY3JMIUK7Rd5j
	jBU3Yu+BLTCFTBHdXJHTZ/MwzQp3UNM12iD/zWudg1BYF0ryalFwBSn/l7PYeBf39WxcU34Beuc
	OZWxnq5bYYj9L6xeuOmZ+ZmKgMxdHnZNCClKKLzhSSy5b6x1rV9aXza0crwwGrTuoVZt6K8OyEZ
	Rcty0ZXO6Ml3nGqjoSzNBAeY2SxdScv2l1O4j2mFsdk2uc5IyvbHvvv88YKJh1oS91Bo/6DI2Uz
	1z2kLmRSheHvS3NtQ/n8OJKowEQ==
X-Received: by 2002:a17:90b:4a44:b0:3b8:a67d:ba5f with SMTP id 98e67ed59e1d1-3bbbb487c63mr5760111a91.15.1798079273520;
        Wed, 23 Dec 2026 18:27:53 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm24944557a91.1.2026.12.23.18.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:27:52 -0800 (PST)
Date: Thu, 24 Dec 2026 11:27:50 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Rich V <rich.varone271@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: accept inodes whose link count is above their
 number of names
Message-ID: <ayyDJtXy693ggeEz@hyunchul-PC01>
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
> 

Also, could we move the link count check and correction to
ntfs_read_locked_inode()?

--
Thanks,
Hyunchul Lee
