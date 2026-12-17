Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F8E606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 23:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DV3qI680;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BWDkmbop
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=; b=DV3qI680LrVUZiZ3EixClmcapN
	bBFuQohlAo43Qj+nuhTIASotkwxJikY4Fms1UCdeKTOt8qZFgLP57eqLx2LyJywr6p5DFQim00ua8
	9N0lAYwCPNgvuV5Jz10JZGgdb9x1JFFkVJdvJemshFvjM4A+pPlGtmi/AAnkjWeSYmQmcetBj+DNT
	0cgsotIKEEwp9qzoEX7R1WsI/rf9/1ttO1jjlPvfxdmjir5ZvK2WVdEiuaMze926JVAQ58SaAGUtE
	VKoJaiqGLvFeeTouKXZahdquXVq4TEH7JofeSskYgdsdzIu1QV0U0lJlCgvJyrWrAKsj7ULxHhgqF
	tnBZKqaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKZ7-00000000hnW-2D87;
	Thu, 17 Dec 2026 23:07:13 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKYw-00000000hjS-0aAg
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 23:07:12 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so1153902a12.3
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 15:06:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548818; cv=none;
        d=google.com; s=arc-20260327;
        b=oeShQ5j+vYcJAiXVxMyO9j2106CBUCXMqpFcdm6ign665Wpur/tWl4IZMTTxp7DTho
         f9ERlVxekfgeV+sNIQ2ljSJ0vMA46Ja29I5JvTAFuoca/+X+GCNXVOMH3QVfzRgoEX1b
         Ib02mxMJaG1FqKcRi9rn0v13kgQIqvI+BBMX9Es6PpYLwB1P6fCxzlqh/HhoX589sVwQ
         4rJdjD5fy/jiRIYo54CPkJcixe7rMDeqXLHR3z08ILqpIkJmAbGZEqF9BdNTou+ONYQS
         ZfkD76BZNlNaOpEg/ONul0B1zV3P8t2I0+u3MeX+aqTp09GCPQTB2StzeeL4wFsP6bC8
         BkGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
        fh=6aU6hAgX+gnkl6pbCiAESpDpepZwMa93btHdyG9dZzI=;
        b=C98KBElNaYO9ZQmhWVkxKpKgG7oEqSRqemZj6/EgHaqTOFHjpXRCEVL7Mag4G2TEQq
         FE10v1VTjp8LLuhHfxx2Xhi79OVV4RK8autnmD9GWrlOuq5AhAve7FlpUrB5wWVcd49i
         PXdSwberMli7/1anan2CmUiJHH7YvDlcUf0/T7AWDbghxHyUu00sMBEdAFimRWQjBmUp
         /6Un1U4aH2yKjllU7W8v5ztnoAJlOoD+QBdrCheUmdaogb/Q7RFm9RWMm7Pwy11b2aT4
         b/DorXP/AXLmCuZZJ5mHOCi5hVK/AzSrAjSBJWc0IhaS6MwxcbRahTsJAxUBMJruvopa
         XDXg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797548818; x=1798153618; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
        b=BWDkmbopfag4QOUvyEFNj55qXKM7xOHsk8Xcj7lIEoSjxRG6FMLwFBnid6K2lc/tmb
         iLEe8S3TrREX2zqUXLlgm0yb+jqQBsdS7GWztWSIPxCyaqlOH8GlHbM/ChFh8DmVAq6C
         /bH2jVM9d/V0PZ1Hrso3Ljh4Ls2eBj/bpQcbouVJpMkM+JqfVOz6+oIy3KR2l+JQ6Oor
         fCK1iihGKP2w2YJsppa18ZOsuKftKKp9zWk9y7GdQHH4s+QG8eZKIO5ipeNwCuU+6fJj
         vvOc/zXggluKre83aLx9oBPHMEl3aikKFh0xReUH3E0DbEf6tjQkKjXROsbH2WyZgEYG
         ci2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548818; x=1798153618;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
        b=eDdVOqM6pdwZWRWjSekQaGNwVORyC1crC3XATfSWOfpYVeTm0KIbuLZLRaKzJ5OPXZ
         93TLfhZDShK67hp3ESGOSMhO7MMcdBJTJVqnPPXmOMSYHRDwDIPM7Gx0kvGNsuvbahaP
         9S9/iGyAL915AFP8RTsldp8O1XE29KcyP7JG/82xuuwuQomHVSboeZLBXeGfFTemErgF
         OxEkeavZa7hom8tzbCVGrgsNVMZ4xLozsLbYAwb1gc5xOoTwKgpsLhAV9wSwuDreU3Vh
         GrQO9gEU6vU0+3MdkkROieL9zb/j7868Zi1ai+4UbzA4ZhCyPBQIccnVmo0skZ+jXvwe
         CWJg==
X-Forwarded-Encrypted: i=1; AL+hErGzM5C2K5inSAA3JMGE4PiSO/L/P7O4A0wCr4jd2c6BMM5SaitnIRxTOYtgekkW8mU8CPmEIYSOXiIJArV3GQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHlKhvNLsG1NmEaDxa9nQnPPVIKye+Efrg7aoojDRWE8dKteyZh
	VxZvU+/SwRSdbrObedaDD9RVBeDSZj86CJVL5OqiGsTcgNPHJfYADdERdB5h7zlR0jd4gFTTsci
	uvvirue5xO0MgypSAkw2sqXZhtJBc6fiuEs0nEmaGpQ==
X-Gm-Gg: AZFdTZcHcZwB9z4mjWrwq7G3Jdg+IbWCCJzBQmOph4Op9E9wMazJ8YK5zY3CXJvf3+v
	XcwSjFHLlG4Rc6Hr1Hb3YEteMUnB3iuHVY5Sm/7fhnrLqsrYM7QRFP8YtwP/m0fwE4bepvmg0ne
	D494NDimRFOvRTh4W+cT2iIl/2bVZw+dpcnXE/Q8zyFB0gZtFdU86JJOxIw6ge1FTCn1POOqrwf
	6lqd9ae0ZAWjXbtCSEHU37CUGeIhWo65E3zsGHJKeJRvC6QqMB2J5tuPE7rbrjEQ9KCB+oNjSzk
	ip7KxlzB1whECthMkOshDr/aJFe+gnsDUvK8qLf0/m9I5jwFlBwuMkElTbS4cTd7w8jLnwl/j+E
	d9I6mwIoiLfbW0qBrWjbERn38DziQdQcKVIUkoSl7iqUuenLEfJ4uTuAt
X-Received: by 2002:a05:6a21:ed12:b0:41d:30b8:7261 with SMTP id
 adf61e73a8af0-429e9faba95mr3886880637.48.1797548818162; Thu, 17 Dec 2026
 15:06:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com>
 <20261117-mt8196-smmu-wrapper-v1-2-229f04d9f693@baylibre.com>
 <87pkvlovl5.ffs@fw13> <CAFGrd9rpU+HN4V9jQ1ZM4yCJt-X_ewMWsOuvvPMqJcz7CCgjJA@mail.gmail.com>
In-Reply-To: <CAFGrd9rpU+HN4V9jQ1ZM4yCJt-X_ewMWsOuvvPMqJcz7CCgjJA@mail.gmail.com>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Fri, 18 Dec 2026 00:06:45 +0100
X-Gm-Features: Aa3M54pbglg4CQmacRPwO59pC0VVFxedcHeULd7IXkM9c8qVj5iTfOfXWbvJgEM
Message-ID: <CAFGrd9pirESruTpGeWVJE7f5_tEROtV5MM41N3mf4CzCPo2Exw@mail.gmail.com>
Subject: Re: [PATCH 2/2] irqchip: Add MediaTek SMMU wrapper driver
To: Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Radu Rendec <radu@rendec.net>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_150702_434142_7686B097 
X-CRM114-Status: GOOD (  11.87  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Tue, Dec 15 2026 at 12:05, Alexandre Mergnat wrote:
>> How are interrupts in this domain masked?
>
> They are not. The wrapper has no known mask or enable register: the
> interrupt handler of the MediaTek downstream driver only uses the
> status, ack and ack counter registers.

I have to correct this. MediaTek has since confirmed that the wrapper
has an interrupt disable register at offset 0x8c, with one bit per
source: set to mask, clear to unmask, all sources unmasked at reset.

I tested it on the board. A masked source is not latched: an occurrence
that comes while it is masked is lost, it is not delivered at unmask.
With the lazy disable of the core this is fine: the first occurrence
after disable_irq() is acked, masked and marked pending, then replayed
at enable_irq().

v2 adds irq_mask() and irq_unmask() on top of this register and masks
every source at probe.

Thanks,
Alexandre

