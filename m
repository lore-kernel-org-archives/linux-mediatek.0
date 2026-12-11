Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C58606A331
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ybXwAmiM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIKYQCB9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q+cs9+v1xCQqwLPeiw+DVe+B0pRRNJinkCMgg3Tlujg=; b=ybXwAmiM3e9eOFUmETnIUXbWOE
	efqwmt9FIJrCXpBzqmLgBoi5IkRXhOAo/QrBPRzyYAcP0pYHmeXxoM1Ie+x/NTEp6DbegESdIb/9P
	q53pfo2VZpJYqziCEPl+qYwo35Nh3iUoAebfs+MvWiM9zaM0pZdyGu9HTsBx9NKEMYmXYIxf+lbBa
	W1TJhYV7J0Hd4KAo48DbY99YFe3X337tmTkNBZfsE276h9XNx3ixLkMWYYAXhqYJ9yWUV9p937goZ
	5Mwf2zP6j0aOExuO5rjhkmNGC0LfeDhbNYzJR8sVBMI+q9Q41OQlBwipos2OvXhHoRXAuJxggxUB/
	zfkO4Lrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmw-0000000H3MR-1kzz;
	Fri, 11 Dec 2026 01:51:10 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpms-0000000H3LH-3lsm
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:51:07 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b5ffcf1681so631137c88.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953866; x=1797558666; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+cs9+v1xCQqwLPeiw+DVe+B0pRRNJinkCMgg3Tlujg=;
        b=UIKYQCB9FwKtkyThK3/OTAavgZ9aYES4UVw7ipJ22lCKORs0uI9rZaWCOEtfqjJqh2
         uz1Klmq74onyMORMkXZT3DyL25fQ2WuwH67zr1PYWdQxYNiLWIygCm1B8wSMpbdOptLJ
         5xx9C/oltZqVRselmJH6eownGQOBEeYuVQOidlC/4DFK2BkC+y8PF9CM8tahBIFWIJ9+
         0834b1KwMRYPx2gDd5bfdr66BAucNmvZ3L8uwLbtCmF2kjfBWfGf0ei46i45HJAiWKE0
         Q/37KY107h4PMInJaI/kfs3yMqsvQouy3l2Z3soWVOed5KS3tERmVN5lBDfgLm5hytt7
         lxIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953866; x=1797558666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+cs9+v1xCQqwLPeiw+DVe+B0pRRNJinkCMgg3Tlujg=;
        b=vZYbhuudnd1Bak90Se1J55XJsihJ45/9tTwC2YvYllBZ4qrDr3t+eyxrbHTWHjp64s
         kTfCMP5S8/0nyiLVQ56IQWe7/anIywy0ldSN7pKUpyfD/qaf79LIGbtXFPG4an9t+LEc
         IMOp+2LPeLzqulTvm0r3TJjRukmuWA4poecxIzevxm++euzB0hR9ZiU21Xh/Uj6o2xkG
         pKWXeo472/yXWletgRA6JNVRuAkSYvsEtHqMNxJ+gs9XbfUiPzibn411n6nHGvpHDupf
         SAE04qjpxfDYOb6acupZ5PxtoikzaXir82ZHY7zEJE7iAfG7M6tlkPqapt6BUjGHFmwU
         TPTA==
X-Forwarded-Encrypted: i=1; AL+hErGHAqAo2npSZyvaOTBqNzuVG/0yG7W000Detc/5NsODWqFwyqHJ3rcqcyH23m6GWq5E3M2c4j21h+OnrC79fg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9IY1naW3vzPHO/QXxBmZG0Ms4U7qd+8xsgMULLpsu3kPklAnsm
	Wco3z/1PfKFetY+VE2YblHIj7MBZiL+BmTdTSMDQMK35dztu0X3k+RA0
X-Gm-Gg: AZFdTZeRTp+TrL9dKxgFFIKhwng3ycOH8n7Wg7X97CRXbUe4DS4hDQfc0OJxYzrEi8u
	PThX0zUY6/NVf68doMfLtzKJAS4xvFKop64SiFXvzfncQq9gKOpMK2/C2HHLQx76mhcld4VMLTq
	wWXPNtkbCfIfd6TJ8Czp8yWHnDQ2XRsCSClA9Ju0IcJVaXJhZKdvb6x7WB4WUNEVbiBD8khpHL3
	WFdFhinBmxsyItomGXisBkjLI34U9TJD4zPhj8/eRWvYoKMiHbkFrViIjrE8OHsCoXIW2bMyMz6
	pXvFZTMJimbCzCQuAFVQvdTHRLYcW4FWPqg7QL5FAhvqf+pHCLbiEroIlAmZPM1tm6LdVpg/EpP
	7e9PBaOKr7NVe/cFsDnC+1sTQ0jK57vlu6EeNn7hH6KmiThvdHOTxbAYepyiJjoiYptn2fBaL1T
	trTzETpMD/19/YHPVqT3c3IJpWb0cf54dksk5J+BQdlSiTnWk+9ayC3rCnK4oP9Ze7y6CzgWHGl
	gwxb61Ircq/p/s0l+USR8x4gLdFNUtxkwnHgeG0wMuHerofDkYM7RKh7wwq02ICg0O7KDTPjgUm
	35GQulYuWGjUBZwHBG1cp8786VhPvMBhQDYOjw==
X-Received: by 2002:a05:7023:cca:10b0:1b5:1c22:6fea with SMTP id a92af1059eb24-1b614c20d8fmr1098413c88.0.1796953866167;
        Thu, 10 Dec 2026 17:51:06 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm421005c88.13.2026.12.10.17.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:05 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 0/3] wifi: mt76: mt7996: fix per-radio RTS threshold handling
Date: Thu, 10 Dec 2026 17:50:58 -0800
Message-ID: <20261211015101.2961031-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175106_934750_8E3968E9 
X-CRM114-Status: UNSURE (   5.59  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This 3-patch series fixes per-radio RTS threshold handling in mt7996:

1. Scope mt7996_set_rts_threshold() updates by radio_idx instead of
   applying to all bands.
2. Encode disabled RTS threshold (U32_MAX) as len_thresh = 0xffffff
   and pkt_thresh = 0xff in UNI_BAND_CONFIG_RTS_THRESHOLD so hardware
   programs BNx_WF_AGG_TOP_PCR1 to its disabled state (0x3f7fffff).
3. Replay each radio's configured rts_threshold in mt7996_run()
   instead of overwriting it with 0x92b.

Yanghan Ye (3):
  wifi: mt76: mt7996: scope RTS threshold updates by radio_idx
  wifi: mt76: mt7996: encode disabled RTS threshold properly in MCU
    command
  wifi: mt76: mt7996: preserve configured RTS threshold on radio start

 drivers/net/wireless/mediatek/mt76/mt7996/main.c | 18 +++++++++++++++++-
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c  |  4 ++--
 2 files changed, 19 insertions(+), 3 deletions(-)

-- 
2.43.0


