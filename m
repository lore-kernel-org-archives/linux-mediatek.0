Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081A0606A323
	for <linux-mediatek@archiver.kernel.org>; Sun, 27 Dec 2026 08:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QgLXtrzi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abLOhUpN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TLngMqNAjfBHzLOXKs7pJ9s93jfXyYUfOXvmfV3WK2k=; b=QgLXtrzi4NSpWvJIi7iEHqAirL
	roBYdJDeJTT6/7FhOTmqpqRy7JcmqXMC6fDhbPQ8tSMCKAA7NxahZWO2OHfzwmRszGtmnAI+B/VR/
	OpoJPnOVaDPTFlZx7hp8vn6grxBm3PLoecp2RjWPJeO+CXXawORimp3/rU/gE1WVgwcmlRuY7UH2z
	6hiesNPqP/O4Oi9PGy8sP3qUSYa13kawzYo6F1lnN7xeaCTEaqEZmqUlmMrMHAR84x8cMp+H7aQ7O
	Kthg7KorzkBGN7YqfyaK5qZb6c5F3kBDABPrV6OOnHKJOz/tNrwCgaIT8GDNcUeShzQeX0wxGvncD
	4W/cMGlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhjQX-00000000Xve-2MS3;
	Sun, 27 Dec 2026 08:16:25 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhjQT-00000000XvH-3Suv
	for linux-mediatek@lists.infradead.org;
	Sun, 27 Dec 2026 08:16:23 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-15ea896ddc8so5253107c88.0
        for <linux-mediatek@lists.infradead.org>; Sun, 27 Dec 2026 00:16:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798359381; cv=none;
        d=google.com; s=arc-20260327;
        b=QFmtd4wjkD/sCLTw1Cv17kH+DNKKPcXFrw1SfaM/RUwSEYskxRX3YRsp+E7hfrf/6Q
         01HAYJWNfPiQHyf0QhQ7DOM4ptKsmkmHt7gw/5IAHW/qk6lyHPk1aOWK3ufcXMRi2YS5
         HWy9xYZ6eSd/ImjYJBYLmK/6QO16o1IAZX+vkG82NBSsE3kImoWuiMm9+CO3epqFABzw
         zOusIbQmwdzB4E9xm3Ms6Z6uP1GD6B6eLpJg59dFixl5X+7Iz4vPGtMytxfdL3IwF54w
         jurYD3Nr69h57oQwoX6ZwCwhcsdZMg6EOtq/qQgnWaIQJrj+dLZklYWVdWPS/xC/klsj
         V9Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TLngMqNAjfBHzLOXKs7pJ9s93jfXyYUfOXvmfV3WK2k=;
        fh=3Es8XxGGF3Fh5awEH7hQJ/2pr/bShCutDSJmavHEntM=;
        b=RTZzW6CC+Gbt6MvSgzjsbZN2xoZW+Mtz31n3oyOeHqcYu6lpwIJkoyV37UZl0FuICT
         qH3uw2qTgT5E7ojMyNt2ihiePl37QUI/8RZLRutJNr3Xnyc8K27g0OQX3XIqUxjt2KtC
         Xy1teBmkLMZ7rtak1hLNY8pxvfohrAHJMfR4cx2WOwYpW3iUlonjeWW5kt23wJBaV9N3
         ugIflav4OGmoxaEcjSULJ+lj8T8vwtt/rKBIhb2Icq+sOqB6Jt5Oj8DaSNUvx6nVJsgp
         90sAy5nnMLbIhMURPDoI6mP4N71s6p39RJA+NkzmWX7vKdQN0APqs7oyIEIDEZ+qv6QV
         dslA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359381; x=1798964181; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TLngMqNAjfBHzLOXKs7pJ9s93jfXyYUfOXvmfV3WK2k=;
        b=abLOhUpNzmaYBFWrOoAUGieHLc/jP2utsnU7AjKYoRRgeP7Zj5gKH+WWItIDUJcL88
         7rZCQaNQxyZgms6nAu7wdBa4vWRXwLdhEl35/je2q71BM4Low7SRkJLCBQQsKbE1hw19
         Qg9TY++49xF2KjGXGn/SJPlR/lSO67WZM781zMTrFIRW7u4v8knJmty//jNUCTS0HZ13
         +BvxgcphcbKf1aYMWjXWz5VFuJHT8lgCckLUf7kQo6QilWwHGRFFAO5AKhDa4VSVpSo2
         rTFj3Q3DebqhNHwjuiC97q+6h2s7RsZGbCgY5RGoeuivOgL+fK5FredfrtvPWJLM/2G/
         yHIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359381; x=1798964181;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TLngMqNAjfBHzLOXKs7pJ9s93jfXyYUfOXvmfV3WK2k=;
        b=mXxZefSyVaE9VxWcZvGVZohlc7gQV4T2SD77V6V8vb0f1cwGGR9Hqzes+wBOgX6kti
         7M2DCCuznGcj1AKNV4i7QSY0ZutuzOzu/bZQQouU77JFSZuiyh97JumJL1B1x37xi3a4
         TWNqldvXkdw63L4Fo9SZN3gnKXh+fRk8lpvDxGHcrXdNVT/i8wJg/VWMX85n+Q0Vd+31
         iqPqAVi5DkJrGIzLLLJXvhZqaUz6j7Jrqy1IaXFhhx0/37FKfEYS6LWtFseNS3/x6Hgq
         UMC+ntOLR5qqHP89SHqu/OKmLSHu18PpDnLhwJ8YTEr5u5Z7yCmVp8YA2i6k7hF5M9IG
         viqQ==
X-Forwarded-Encrypted: i=1; AL+hErE4Ifusys9hL/SAWlmuhPMf451cbTQn5mIfdMcVIrxskeHfzzznt5/f+eQuLbvd7+BQPVgMY8QFi4zkW6osUg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFHz2iQjeILk9UluVJHdjRIUgtVoJU7TXUV3FcaTkHAHmHV6ACo
	rB6G92Erj6NZGdcFVl3at0DzmPRK0ojkauBeqVDixZ3I5MM74w4kjr10W2COypqnlSMy398rSrI
	xvCN3KezA/ObBU5f05hXqLtX2QhQcEd26D3sbsRPFfA==
X-Gm-Gg: AZFdTZe+L2dVQxJ+KUWxum9D3rmDD/OOo45JwSYo34+gvbZHp9fnJs2Hp64kn0YWa78
	Qs2o/zN5FRVYG/zizrsJb3WKne0VDk55so0C/NCFFwkjiXZDoasNf1icLyly5KkZcuBJfF5Nkvs
	EhszWyVQ0o6TIvtyU8zwSvybXfdhfuTCPzoe8qz0+58uBcwBVbAbL1mrVnkbLLSp3udElg2OEX3
	UccGGTZ4GivVGUbieMZKp+Ybt5zh81up5jRX60MaKGWCdCwcQRaXb6JThHlvlvSu1poh/0lph/6
	LzGIftSV+bOs7WKkbLZR+yaKd54/gP6ucwvwqY6YsfGtsEjouRgOG/wJljkqL7AApGdrEOwmPIV
	1ybiKseWfsi3kTfp584c4TpRYT/Hco37j2TRtoaL3V5Qje7gnBeSSMo9UmD1y8avAzgJnsSU2AS
	r22ThMqO6+0bVR7GAm+HPePncH7NYVLfn/Erb3A9rKOog21OA3tVfqyyu44SanYoLGKwyhyM3AR
	w+fdqgt/nvj2nhGhX0=
X-Received: by 2002:a05:7023:c9e2:20b0:1a7:7160:ffc8 with SMTP id
 a92af1059eb24-1c9b6883eedmr15476361c88.10.1798359380540; Sun, 27 Dec 2026
 00:16:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Zirui Wang <zirui06@gmail.com>
Date: Sun, 27 Dec 2026 16:16:08 +0800
X-Gm-Features: Aa3M54qYoBzro4mJrK-5tbjduWNsHpKIw9JhNWGOwRUOENQMaheiT-cu7GCvOkA
Message-ID: <CADPU4GihFiQN3j3fYCY5WzczPpWppiToPGi7hrsdHNK-jAPOVA@mail.gmail.com>
Subject: [BUG] net: ethernet: mediatek: wrong RX checksum mask on MT7981 and MT7986
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_001621_871114_37EC4E6F 
X-CRM114-Status: UNSURE (   9.50  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Felix, Lorenzo and netdev,

Could you confirm the RXD4 checksum bit for MT7981 and MT7986? I
reported incorrect UDP delivery on a Redmi AX6000 (MT7986, OpenWrt
25.12.5, Linux 6.12.94). The same apparent mask mismatch is still in
mainline mtk_eth_soc.c.

In an isolated PHY loopback test, an ordinary UDP socket received all
four fragmented IPv4 datagrams after reassembly, including two with
deliberately incorrect nonzero UDP checksums. Clearing only the RX
checksum metadata at TC ingress kept both valid datagrams and rejected
both bad ones. Udp InCsumErrors increased by two. See [1] for the
reproducer and independent observations on other boards.

Commit 5e69ff84f3e6 ("net: ethernet: mediatek: use ADMAv1 instead of
ADMAv2.0 on MT7981 and MT7986") changed the descriptor layout used by
these SoCs. mtk_poll_rx() reads RXD4, but both SoC entries still use
RX_DMA_L4_VALID_V2 (bit 2). That bit is part of the FOE index in RXD4.
The no-entry value 0x3fff sets it, so the driver can set
CHECKSUM_UNNECESSARY even when hardware did not verify the checksum.

On a GL-MT6000, grzesiczek1 reported that the checksum status tracked
FOE bit 2 across all 65,011 packets observed [1]. This is independent
evidence for the wrong mask, not a direct measurement of bit 24.

The proposed fix is to change .rx.dma_l4_valid from RX_DMA_L4_VALID_V2
to RX_DMA_L4_VALID (bit 24) in mt7981_data and mt7986_data only.
MediaTek's tree makes both changes [2]. Gleb Pesin's feature-flag RFC
[3] touches the same receive path but leaves the masks unchanged.

I have not run a kernel with this change. The successful test above
used the TC workaround. Could someone with a test board verify the two
masks and help take the fix upstream? Please let me know if a patch is
already in flight.

I used an AI assistant to cross-check the sources and draft this report.

Thanks,
Zirui Wang

[1] https://github.com/openwrt/openwrt/issues/25717
[2] https://github.com/mediatek/mtk-openwrt-feeds/blob/4ee9f9640bc0793fb148ff8d56f8cd076f57dc09/25.12/files/target/linux/mediatek/patches-6.12/999-eth-10-mtk_eth_soc-add-hw-lro-support.patch#L457-L467
[3] https://lore.kernel.org/netdev/20261213-mt7620-ethernet-rfc-20261208-v5-1-a301d5ab45d2@gmail.com/

