Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378886;
	b=ZMN4reCorBE5+AAwWUW9B3h/pgC7mL4IxZ+JhrPKQ1Ip5DfvzCpyyeMI7AkbodPrAbFS
	 LljGikEflpNe6kdwE/A4ltPHeiY8h/dDbrG0fb8nGL/a3l6cyxB2K9QOEPn18O5Y7tN+H
	 ONKebuWiFqZHiDEu/KSnk6q+EcxB+s6jxqaIcXnkauVWztaWcRmKdxRIqN7GXzfV9G0W/
	 CHKU6x4CRGd3LDQw37nkizk96Lo3q3sK6VZsTLvoJ9OZ+Q+9MV5uXUEzzyX9UdrpQMdaq
	 coz/4v5gaoKDBTdrRJXtIPF/nhYXtcJpC10eBcbsJB7EUIT4QFFW8vZtzWjposOc55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378886;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=MHRx9qp2xjAa/hUt0A4vAd+W0FoMhBwzc/nhoBxVBpY=;
	b=Urt3CFTd6ZtxZ1oc6Wimg74f0xPd2Z60zERhk3wmhsWt5Eqcj4kI0MUVI7NatcvQ8bmA
	 ahbJX43SNb7Iam79eQQ/61WmR+KkPW7V1je+Rl9HI3iBdQi/VsDDO+im9S8E7TtQa19Sq
	 mg5BxvRU043esoRPinoSNJdbz6IXOhXY1l0+8/Smx4BQnOEzxR7gVarm8L6lzmNDEk7hf
	 pdJ8p5HTDEdhdk28peT7KHBEOdZNGok7FtECIOL6AcY4g7pqe+hbAn1VAmyElhlYlHo3x
	 QyNXcprVsh/AAMbs0yMcKSr+em09BvZR0ebCxoBJxgH+a6gVjV0Ww5ulxMwfT/tvwAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=h98Kruz1;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150C3606A322
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 10:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 150C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=h98Kruz1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=MHRx9qp2xjAa/hUt0A4vAd+W0FoMhBwzc/nhoBxVBpY=;
	b=h98Kruz19WCTe73W6p4xJ/akq08dES8/o1F4h/rkIr0oyw+poHqjFScZTWrxRL
	RkBds9g/FgR0Xj+eQqIhyFPMznitK1/gh5w6OeEYSGO6LYkBuEtdjrFQ1JZXF9ek
	ndm6VxHZ/21fpE33NnepvsskFfI3McI5VwB4P2ZRdTqAQ=
Received: from [IPV6:2409:8900:1fc7:c434:7504:5cc7:aed1:e845] (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wBXzqH3kBJrVCw1MA--.45359S2;
	Fri, 04 Dec 2026 18:07:52 +0800 (CST)
Message-ID: <925a6d75-9137-4825-86a4-1e103351fc1d@163.com>
Date: Fri, 4 Dec 2026 18:07:51 +0800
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
Subject: Re: [PATCH 2/4] ntfs: stop processing after a decompression failure
To: Hyunchul Lee <hyc.lee@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev,
 stable@vger.kernel.org
References: <20261204055442.3619912-1-hyc.lee@gmail.com>
 <20261204055442.3619912-2-hyc.lee@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261204055442.3619912-2-hyc.lee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBXzqH3kBJrVCw1MA--.45359S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw4xKrW5Gr17tF4kKr1kGrg_yoW8Zr1Upr
	ZrCrWvyr4kW347Kan7KrsakFyxZ34rGayUGr1jgw13Aa45JFn3Kr95tw1vgFWvyFZ5ta1D
	ZF4DWrWDJw4YqFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2iiDUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RjBjGsSkPiMaAAA3J



在 2026/12/4 13:54, Hyunchul Lee 写道:
> After a decompression failure, ntfs_read_compressed_block() logged
> "Skipping this compression block." and continued to the next block
> with "if (nr_cbs) goto do_next_cb;" using the callee-updated
> cur_page/cur_ofs. These describe the failure point inside the failed
> block, not the next block's own start, so every remaining block would
> be processed shifted backward and the unwritten tail of the failed
> block would never be filled.
> 
> With cb_size < PAGE_SIZE, the only case with more than one block, the
> whole read covers the single page containing the failed block, so the
> page can never complete and processing the rest is wasted work.
> 
> Stop the read (nr_cbs = 0), let the existing release loop free the
> unfinished pages, and return the decompression error. This also
> stops the read for any error exit that may be added to
> ntfs_decompress() in the future.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
> ---
>   fs/ntfs/compress.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 86381ca2b878..eb2538b4c713 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -804,7 +804,7 @@ int ntfs_read_compressed_block(struct folio *folio)
>   		 */
>   		if (err) {
>   			ntfs_error(vol->sb,
> -				"ntfs_decompress() failed in inode 0x%llx with error code %i. Skipping this compression block.",
> +				"ntfs_decompress() failed in inode 0x%llx with error code %i.",
>   				ni->mft_no, -err);
>   			/* Release the unfinished pages. */
>   			for (; prev_cur_page < cur_page; prev_cur_page++) {
> @@ -817,6 +817,7 @@ int ntfs_read_compressed_block(struct folio *folio)
>   					pages[prev_cur_page] = NULL;
>   				}
>   			}
> +			nr_cbs = 0;
>   		}
>   	}
>   

Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

