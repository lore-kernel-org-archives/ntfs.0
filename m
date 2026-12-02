Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214248;
	b=QUzxG8GVzPDXZybGjRf+Pb0HiG8DN93dsQiJABTPhHiGX9A1oEnGNqnRBo5VQla8/34E
	 9G1skZ6bdC3WZyzprqZp7CTTgWyf+fsDUyi2clami4agFn4pXs/mW7ojZsPGGtzBY/Lcv
	 pD66W3uJqinUtvw25X8z6yoKgwlc3JVOoJAwqvIC4Mmf/Tb7o/u2Y5xN+YqFYlTmHgKNe
	 tLPrPOBnsE5lka2go/MkKrXEdMLXr4WZ4LIFpUQnqaLhpzrvUFuHd5M5cxAv/TE900hEC
	 Vmu5KYaFTfV4/lhe+LhVv0YfdCKWgtK+FJdTC3Dn/aZXutHMUyxVvUDRvuwHqSwjglA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214248;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vFneKrkrGqIpudyuaDh4KOhea8Qv09F/GA7BQI2g9B8=;
	b=dxiqXu2t6j8AZYJLgFptb4Ww3zC7cOUQRJjbvLrufnrGv3AsFH3iyt9e4ElNt/7cOLN2
	 QgVthvuKZs+mWbZ76/ghAYGJtDzjdhMQiPgoa4kZXF4CYIvJcRgt8n5wxlTu2Npd4HQgH
	 Ko2O7fu+mgXjXIGSqgKc5v4a8dYdMZkXfOY14e1ZPb5i1gcTcbZyE3FyOSIutZ2GLsc6i
	 4ytRksnwMEHkVvhGtl+U5eFPSee5zHfE1sCMBXA55qhXr32R1bimLT4tbF7GtV2+nLzrM
	 chVSVZnEK1M9U/5FEczdXIMqKXgDJGtY2gEbgkEhL72aZayhzZ5fnYk/CGzpS/4znqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=amg0bvE4;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A8F606A31A
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 12:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=amg0bvE4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=vFneKrkrGqIpudyuaDh4KOhea8Qv09F/GA7BQI2g9B8=;
	b=amg0bvE4b3KojKouMb87YcOXqnQxJKDmmIXVSOhCTtwroIRujakLFFv9YTSki9
	7iPkA5DRAYl/61KLeO2mogoBJEira4/RjZvYhdKS8CO4SWztey0M8LgU7ShO6xD7
	vVQM3+9fKvc0haF5tS67m9i5f4k2bqRvPRkphbr0Q7xs4=
Message-ID: <25c89cfc-2a7f-4b57-b5d9-1355a75dff50@163.com>
Date: Wed, 2 Dec 2026 20:23:45 +0800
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
Subject: Re: [PATCH v1 00/18] ntfs: add local trace events for data and
 metadata paths
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
 Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
References: <20261201082724.1167008-1-dand_wu@163.com>
 <aw9_HIivsEnt2yP8@hyunchul-PC02>
Content-Language: en-US
From: =?UTF-8?B?5ZC05Li55Li5?= <dand_wu@163.com>
In-Reply-To: <aw9_HIivsEnt2yP8@hyunchul-PC02>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgD3dQ_RDRBrzm2tIw--.21272S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XF4fuFWUCw17tw43KFW5trb_yoWkZrc_W3
	yq9a93KwsxGFsI93y3CF4UXrn5Gr47Xr1DJrn8ZFnxtas2ya909FsayrsaqFyUJ3yvqFn8
	Krnaqa13Wr1S9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUU_Oz5UUUUU==
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hJW7WsQDdIvRQAA3N



在 2026/12/2 10:14, Hyunchul Lee 写道:
> On Tue, Dec 01, 2026 at 04:27:06PM +0800, Dandan Wu wrote:
>> From: Dandan Wu <wudandan@kylinos.cn>
>>
>> NTFS has no subsystem-specific trace events to connect file requests to
>> attribute, directory-index and MFT activity. Generic iomap and writeback
>> events do not distinguish attributes sharing an MFT record, and
>> CONFIG_NTFS_DEBUG printk output is not a structured event interface.
>>
>> Add 91 events covering data and metadata paths. Keep the definitions and
>> instantiation in fs/ntfs, following XFS's local trace layout. The event
>> categories are based on the XFS and ext4 trace headers in this base tree,
>> adapted to NTFS's attribute/MFT/index model:
> 
> I think these events can be reduced. Many events duplicate iomap
> tracepoints. For example, iomap_iter, iomap_readpage, and writeback
> tracepoints already cover mappings and buffered I/O.
> 

Hi Hyunchul,

Thank you for the feedback.
I'll review the event coverage and reduce the overlap with the existing
iomap and writeback tracepoints.
I'll check and test the revised series and post v2 as soon as it's ready.

Thanks,
Dandan

