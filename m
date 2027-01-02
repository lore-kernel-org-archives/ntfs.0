Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895292;
	b=U2Rzgus0PY5RluheVAtOVggsG/MKQOEdOaJS2UJ79L21HsTCuvX/ijfxebZmsenEgQw5
	 nir06wPOBk164nsFNAFBwIhIgVSwe57g5JMhfQi/S/WKIgrDqhOMgjmrhlcrBNXjJVCJ1
	 qGxqE323BMPHD2alk9Fr1dmgG/ksaq4X67UJEroyuqSHoa+ESEd6jYHdc+vfyoSKD4qeJ
	 jmzc8eF3sKvN5etY7Ed5LwphB7mj5+WSUeb0bUv1mL3bZJoaPvPEgymKtgorMn31SxFsb
	 skePeNeQcJnViQX8v+2BFoCumWaQvCRAy4m8zq8eWv0HdYd5iBUb7fkQvsSn4eZlfQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895292;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=edsxKhDlBTHDat25OtiA6McSqfPm5wtd6taZjMVQ2d8=;
	b=K34KYn2rbBkQmBeNdJQQ75mhsPXkERc0XsUgb5cXUafTa/BKQtksIqmGxiXEvHS1FFjV
	 Mm4bn6BZdcBRQvinNMu5zptqgFrUOBkNa/CMA2o+Z05lfn7mqV0bmdM6QPEi6F7DII7lS
	 05qyCx22ZMrxoWCP/G/xSux53q21Bc06mBPjBhI9NaV9Q3+UOM5ZCfLMXYoNgw1DPOycx
	 BmtOsTd3QpqRI/Ty0yem1Ht5h6Ok5CHQ1V8+SHpumHUciOJd9Y85IoTzGCqZcmeIzuEcL
	 gk+spSDhhOpQX+PvuUt6/O0dfRpSnKGVJsxQbbl9lfJMDNFlscERC+TsryHjUlm/MSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XIUTX+rC;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021FC606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 13:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XIUTX+rC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=edsxKhDlBTHDat25OtiA6McSqfPm5wtd6taZjMVQ2d8=;
	b=XIUTX+rCOkqejgKZkTnnDcsqQxiAupWak+lsmVPZX83nb2kUGV8gfZh/XzQL8j
	x8yqU+8k8h+tUaPh/5ABCoV8ID52XcuYJbj41rGq1tPSeAtQvVzb7HVG7tUG+ya+
	G0nvQNYAuIT8qk/wuFkSMNkLv/hCR1CfEctkbvvFBOFTM=
Received: from [IPV6:2409:8900:1fd7:d05e:9270:2749:f491:97da] (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCnh02d9jhrn_tIPg--.2213S2;
	Sat, 02 Jan 2027 21:07:42 +0800 (CST)
Message-ID: <404299e7-cc41-477c-b5c2-dc119a9a4d15@163.com>
Date: Sat, 2 Jan 2027 21:07:40 +0800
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
Subject: Re: [PATCH] ntfs: do not lose the error of the base mft record
To: Richard Varone <rich.varone271@gmail.com>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: liubaolin@kylinos.cn, ntfs@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20270102115031.3683119-1-rich.varone271@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20270102115031.3683119-1-rich.varone271@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgCnh02d9jhrn_tIPg--.2213S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF1ftFW3AF13JryfWw17Wrg_yoW8KF4kpr
	ZIkFsFkw4kK342k3s7Kw4jqa42gw48Gr47Xwn8GF1Ik3Z5Xr1FgrW0kr10grn29r93KrWF
	vr4UWry3A3yUZa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2zuZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6h7NmGs49p7AbgAA30



在 2027/1/2 19:50, Richard Varone 写道:
> fsync() of a file that has extent mft records can return success although
> the disk refused the base mft record of the file.
> 
> __ntfs_write_inode() writes the base record and keeps the error in err.
> The loop that then looks up where the extent records are on disk assigns
> to the same variable, and a lookup that succeeds sets it to 0. The caller
> takes the record as written.
> 
> Use a separate variable in the loop.
> 
> In a test the disk refused the base record of a file with 18 extent
> records. fsync() returned success and the old date was still on the disk.
> With this patch fsync() returns the error, as it already did for a file
> without extent records.
> 
> An AI assistant (Claude) found this by reading the code, and wrote the
> patch, the test and this text.
> 
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Richard Varone <rich.varone271@gmail.com>
> ---
> Released kernels have this bug, too, and the patch can be taken alone. So
> it is not in my series "ntfs: lose fewer old files if the power fails
> while a folder grows". I can send the test script if you want it.
> 
>   fs/ntfs/inode.c | 8 +++++---
>   1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 86c0dc22b70e..3a682be7b5d3 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -3099,9 +3099,11 @@ int __ntfs_write_inode(struct inode *vi, int sync)
>   		int i;
>   
>   		for (i = 0; i < ni->nr_extents; i++) {
> -			err = ntfs_get_block_mft_record(mft_ni,
> -						   ni->ext.extent_ntfs_inos[i]);
> -			if (err) {
> +			struct ntfs_inode *tni = ni->ext.extent_ntfs_inos[i];
> +			int ret = ntfs_get_block_mft_record(mft_ni, tni);
> +
> +			if (ret) {
> +				err = ret;
>   				mutex_unlock(&ni->extent_lock);
>   				up_read(&mft_ni->runlist.lock);
>   				mutex_unlock(&ni->mrec_lock);
> 
> base-commit: 22555a08b7658197ef03882a1425aeb61142468b

Looks good to me, thanks.

Tested on ntfs-next 22555a08b765 with the device refusing the write of 
the base mft record of a file: for a file with extent records fsync() 
now fails with -EIO, where it returned success before while the record 
on disk kept its old times; a file without extent records already failed 
with -EIO.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

