Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910625;
	b=Lw8KLBfQjLjwDAkU6YbDanLsdb2IJlXbKXodhzFcDKRwpHzBH+bKcbhRAmYnrGcTQ9u5
	 lj8h9Pzb0GprgH6gCei+LgXhGyUOTPfFxqnAgCCNRyNNl2nDDBU/JTVDtlQ8LmiYEJjXo
	 bnrbN9RsMkOf36q7CY5FbymcT2f4ZHK8/KiK4wb1NutMBlMh0/6quc4XsJPQxNzScwLjI
	 vOKHQQ1JDynISlWNF+RiaW1bK/0aYHBv5+MEw168p/q72EoruAToFYTL42dF88sS9vMFV
	 xEZSddqrV5IeINbj2hBy6oUmp3HMW8Dl0qZUHVQOKR1fizov41/CgyN9E5T9J0xoDEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910625;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=DhMwysXAgW8Zi9EytlefHhPmoYjJ99XgG8XvmfRFTaI=;
	b=rh3YSbWg5R0Wdj1R9E5bNpiKRycMuRayo1l0yMNsst1clKOcS29xm1caQu1y3ONI7gcZ
	 KD7RXminaPSYunj1OOuE5FmEuwL5JtQY8LAaSlAS8MR9Y2iRjQyxj3hoRg8Qes3S3HLou
	 3WRciuzNJgo2QyAqi6hftgQ00F59oBXxyY25m+UvbNABoXnYAhGr8Jp0RKSKSH2AMSUjd
	 mHZZlPmZ256HioA2FxkgkUGE3CDrcwnTvim7r+MomAG9bE8nQCFcP8U5yqBizFPcfPcxi
	 VT07FiYTvbKXatSHbvOxBzPNBOldlwafq0T72Q/zZBFfr/0RFk7VD7N+LFLmKSUvDpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AGIp1qVq;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18339606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 03:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18339606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AGIp1qVq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=DhMwysXAgW8Zi9EytlefHhPmoYjJ99XgG8XvmfRFTaI=;
	b=AGIp1qVqXj20YtqVc9dENWsfXTLNjbCHbeKUnLdOboaXmjA21EC/lvBu4wRBOX
	+Fqu3vXgv7JOKBn9KXIAbrdDlHnGzfPjV7ByaO2Ps2flvrxrZDXLRoc3GVQfA4hz
	SRdEnAk7ir1Km0C5QgtD9YdIXxWJ1pQVPR8i0Nyl0xx08=
Received: from [IPV6:2409:8951:626:808:ead6:bd66:a055:697d] (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wAn7cxY8ClrgH2wQA--.54663S2;
	Tue, 22 Dec 2026 11:36:57 +0800 (CST)
Message-ID: <7eb7302c-a5da-43f9-937f-3778be62f070@163.com>
Date: Tue, 22 Dec 2026 11:36:56 +0800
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
Subject: Re: [PATCH v5 3/5] ntfs: keep readdir out of filesystem reclaim
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
 <20261221-ntfs-metadata-folio-nofs-v5-3-208eacbbb9fa@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v5-3-208eacbbb9fa@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wAn7cxY8ClrgH2wQA--.54663S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWDJw17Jw1rCF1rZry8Grg_yoW5XF4DpF
	ZIkFy5tayUAr1UWrnaka13ZF4Ygw4FgF4UCry3u3WSkasaqrnxKF9YyFyY9F10yrWrCw1U
	Jr4UtFZ8Aw1jq3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRia9hUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hl3Qmsp8Fm6hwAA3Q



在 2026/12/22 03:51, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_readdir() holds the directory's mrec_lock while it allocates with
> GFP_KERNEL, reads ahead mft records and copies names to the user buffer,
> where a page fault can allocate with __GFP_FS. Reclaim from any of these
> can evict an inode whose mft record is still dirty and take
> its mrec_lock.
> 
> Run the locked part in a memalloc_nofs_save() scope, which also covers
> the page faults.
> 
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Reported-by: Baolin Liu <liubaolin12138@163.com>
> Closes: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com/
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/dir.c | 12 ++++++++++++
>   1 file changed, 12 insertions(+)
> 
> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 2ff90852bcc..50e0c670039 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c
> @@ -8,6 +8,7 @@
>    */
>   
>   #include <linux/blkdev.h>
> +#include <linux/sched/mm.h>
>   #include <linux/string.h>
>   
>   #include "dir.h"
> @@ -761,6 +762,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
>   	unsigned long index;
>   	struct rb_root ra_root = RB_ROOT;
>   	struct file_ra_state *ra;
> +	unsigned int nofs_flags;
>   
>   	ntfs_debug("Entering for inode 0x%llx, fpos 0x%llx.",
>   			ndir->mft_no, actor->pos);
> @@ -798,9 +800,17 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
>   		return -ENOMEM;
>   
>   	mutex_lock_nested(&ndir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
> +	/*
> +	 * Reclaim takes an mrec_lock when it evicts an inode whose mft record
> +	 * is still dirty. Keep every allocation made under the lock out of the
> +	 * filesystem, including those of the readahead below and of the page
> +	 * faults when ntfs_filldir() copies names to the user buffer.
> +	 */
> +	nofs_flags = memalloc_nofs_save();
>   	ictx = ntfs_index_ctx_get(ndir, I30, 4);
>   	if (!ictx) {
>   		kfree(name);
> +		memalloc_nofs_restore(nofs_flags);
>   		mutex_unlock(&ndir->mrec_lock);
>   		return -ENOMEM;
>   	}
> @@ -809,6 +819,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
>   	if (!ra) {
>   		kfree(name);
>   		ntfs_index_ctx_put(ictx);
> +		memalloc_nofs_restore(nofs_flags);
>   		mutex_unlock(&ndir->mrec_lock);
>   		return -ENOMEM;
>   	}
> @@ -1040,6 +1051,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
>   	kfree(name);
>   	kfree(nir);
>   	kfree(ra);
> +	memalloc_nofs_restore(nofs_flags);
>   	mutex_unlock(&ndir->mrec_lock);
>   	return err;
>   }
> 

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

