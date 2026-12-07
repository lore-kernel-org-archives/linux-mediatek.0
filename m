Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD04606A334
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TXg0Rs/L;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXcLZnP0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fyrqRIZPhCNSdJ45WvX3JktUJ3qb2XMhIedp9ip1br4=; b=TXg0Rs/LlKJd3EkBdY5tpBJ6In
	FHGutJNFYGgGLpkwDz3sjIVX37F8iA/LUtpCY+Lsj03dYRiIywkABI5+IpYmthEIG4Mll3Adbiy9Y
	C9+a2fs5Yq/rf4iBuF47WWfsQs2l2Laj7X+KlUIJZkLwtoBFVavelXmG69jqao/ypa310C7U3LeVw
	xUkZ3hyQKsppMT19iMFvtaviw4UzmxpP/XOEFBDDZgRCFXd+RhXj8xWdsu3N6Ww6esPkm5FAWsepe
	STF/4o7aW7Z7LASblPhlcsWZm1kDIWHWmndS1J0UokM+9emEqAo20t2+jeyWNgxCC2IH0+jW3kWLd
	BIYFS7SQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabE2-00000006LbO-3ljv;
	Mon, 07 Dec 2026 16:06:04 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabE0-00000006Lb2-0u6V
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:06:02 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1524864a12.1
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659559; x=1797264359; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fyrqRIZPhCNSdJ45WvX3JktUJ3qb2XMhIedp9ip1br4=;
        b=qXcLZnP0l5/f1nSBqx8akIquIfNrtAjpr25NvbF5EDXNkDv1ob1UXu0beiYju+HKSv
         KU7Ak5rPy69ZIEUMasPcZpG0UIkLmcu7ayppMweSDJ2nATvwnlIwmM3GMavOMpJGYXyk
         envf/jxThZxSdheochKgi+4Ih/DOilstt1Uplzau/o7o9CmiM3ow7V6TWCrXyxp/WmwY
         u2Zv/G5E7ZJWEXkevBDQDiEHV/Im7utuxKmsTYBZrofrF0ECfowssmSVj2Dq1SXcjR8P
         3NwfhS9dZD5RLX2mbO/ppxqGOFnBGvgFbX061XWo1RJMq0yjoO2U/YZB3znTpGm/zezl
         aHCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659559; x=1797264359;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fyrqRIZPhCNSdJ45WvX3JktUJ3qb2XMhIedp9ip1br4=;
        b=Pe7kXXwcmVVkEL1K4mVhyw6hf/wpeKr+JIc/E1aLwP6osXV7U3akOgdh3o7Npafpwa
         +7y3qiqpXjj0iIOwIZ4OrBTGdgQQi5NIkKBV6lImmfIF35NrzcdENplgeYdbqTwUEDHb
         fryMhXsMQMr2zRWoz1Chem/aPRM94XRfjVgh+779Xjd4Ia7Eafsi2FFfKTZaF621ojm8
         xhTDgHm0mmxfX2x/HrlpoaBBnsvoD/ooL/T0YAcEmjxRYYrzL/zi/+pMfo1B1ADlZEvv
         GZ8FTy1c0X0y4iBVxI889GtNvf+PemXNhdOyGGj2k7S/8k2Cx6zks5FQhoaGRD9AUmzT
         KZuA==
X-Forwarded-Encrypted: i=1; AL+hErFtKjSlCEH5CBn/5uz4tILHXcC05mPk0v1ixy+3rxo+1YurtomBk3jzqRpRMdqgAuwji4OdktML7+bPj4dW8A==@lists.infradead.org
X-Gm-Message-State: APuU4Z9CRNbOgDON6Xoz5UGZOW7FQIB+WRXro6bLcHjtZh3eY+YpIntX
	9YzqmVUnnppaW9qTC52vtCJ7du7w2pDaUOYkjE14LmfWy/Eyxan9F05v
X-Gm-Gg: AZFdTZeKtlo1aGCn1LwgGbu3RbRcd6jFYBx1N6gFJNydfU+A3Re0vqlvvx1BWiaOrnD
	BCa5eIHSsgWVDVUerHwTmaIGwTrMaV/b1WXgvLNhozKr0DGkv2U4oZJzMJYjYgT4Ce8X0qqTHAY
	RAYtrA96rdKMb+rAldSjg/HoQAe1IQV76NC17vAxnEd4zfmowiqavbFgEHHG5GQv7TphkbMOJd5
	MNIt1T9QYY5ZDL39ocfqsm168UHwKxK+YawW/Ue4MdbTnW2kwwvFriuv3lwh8LHUBNZydsQoetJ
	1m64v2Wbkk/+2jgknuTbyj+VMPGtgG8P/qk53jCpKeXKYhbxy5y/UuYbyQIjwUM7zDcwFNtCOsE
	cAV3Fs2TOhE2vZXiymEd22pJDpkUcAgMLE3QVefxkYaDKivVFzJFl4YgVm8SqaAHodHDL1/oyn7
	KBWYtA51gH+vclNrG789ttziwXUpwqVDpcNAOhZKvPHkrd6Ya+gLxlZaG47U3Nuf3+Xicoaqm9P
	8zsg2XHiTy+odnCElhtCpLTMHvEHzTkzRaB40QTEz/g+RWAr+fbE0BS3VPXZsvzxUuWyGqbSCt9
	9fLRqB3xRPKqN9W5JBhDWT/DwcapNZZvKpKjR2YnfKT2xHOJ9MxX+DUihpzFPQ==
X-Received: by 2002:a05:6300:8047:b0:3e2:90da:9594 with SMTP id adf61e73a8af0-4155f1209a3mr8580887637.9.1796659559214;
        Mon, 07 Dec 2026 08:05:59 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123809ea1sm5555395a12.30.2026.12.07.08.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:05:58 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: dqfext@gmail.com, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net] net: dsa: mt7530: skip multicast entries in
 mt7530_port_fdb_dump()
Date: Mon, 07 Dec 2026 16:05:54 +0000
Message-ID: <179665955424.1195946.10611261861162161717@gmail.com>
In-Reply-To: <179665763555.1182088.8020433850367911296@gmail.com>
References: <179665763555.1182088.8020433850367911296@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_080600_259830_F87FB46B 
X-CRM114-Status: UNSURE (   8.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

(Resending to the lists as plain text; my earlier reply was rejected
by the lists for containing HTML. Sorry for the noise.)

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code:
  mt7530_port_mdb_add() stores multicast groups in the same ARL table
  that mt7530_port_fdb_dump() walks, and the dump does not filter
  multicast addresses.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on mt7530 hardware.

Also adding DENG Qingfang, the author of the commit in the Fixes tag,
who I missed on the original submission.

Thanks,
Alex

