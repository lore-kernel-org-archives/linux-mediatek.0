Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71808606A32F
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 18:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tcLD1P1E;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PPoY5cWi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sAQXs2JQrS47cSww86dtKsAvLzW4EGx+plSbMGsrAlY=; b=tcLD1P1EHz/pjw4GHJ34JhYuNt
	LAMHbY89oeCEiM+MejKzqySGMww5JAKf2pg+BsXYE9aIoQWVJTyvPAD2OBiUPRHBXiNYXUUKYOSll
	sT+ECfyiiV33tDpFf5PITN4MzBzOoEwuBgUDJYHuJCX0bYK63bB8t2UspByuhmqVyRObDsv/elKiy
	z0U0IRawhMl0AUD/7axS8JD3x0uhX/zrpXtF0rJlGKbgOq3XSrLmyY5gTehshYJTtlHKw+X+/l0iL
	8VH3hFbp1YjrMFTJdHoYifJXoYL39F/xK03/Os5mJ2A5mi2nd5ZSUyvfoY7+YeX4OAGLI8rlfZApV
	xEJ7j+Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYMS-00000001DBW-47zG;
	Fri, 04 Dec 2026 18:50:24 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYMP-00000001DAe-2rJx
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 18:50:23 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-170135e43c7so2609016c88.0
        for <linux-mediatek@lists.infradead.org>; Fri, 04 Dec 2026 10:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410220; x=1797015020; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sAQXs2JQrS47cSww86dtKsAvLzW4EGx+plSbMGsrAlY=;
        b=PPoY5cWiuXrknc15yEiPMce4WnCd9im/+ReRhVYZFSpx72afdVz9zuLQP6E5o79s+T
         bzfeYshmqjRtrLEPaLsuA+dmfo18ATZwnfe1CCMYbCtx9rWH461zjZzwbSDvd5khCv2w
         dzzjif+f4657822GT7fjh7hbYygfKXVfxcxDsITt9M48XjIFVp+61w3NsJ/mBt9bjGLZ
         3syqFXdOjmf4Wil8FaP5j6YZcr+MyWkoJL0AZ8Ub1lnbiYvCqR5Qfdif32Zhm06Cmpu+
         /37uKcjNuu2Ou9hn9n7QKeFG2uqG0R2oGm+Tk1RaxPsFH78PdMVRxMJ8ngWqp2us1Eif
         lKqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410220; x=1797015020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sAQXs2JQrS47cSww86dtKsAvLzW4EGx+plSbMGsrAlY=;
        b=Lr0iK2s/73987yFwRzPteivWCQ1M+WYUfLo0Pd6y+5aduHeYoUQF/Mc2V4hSj8oUyr
         o4T846tQu0Ivvgi+efBgsbQ29v+P/XBVyDAj7LRzT4QX6r5iUJervIYONjze0dbFSbMp
         dOL05vH/DLXo7eSbDaUJet9zZxhN/2YufKeir8nUpJodgfDAuLzB3aedTQggGWkLXWFt
         fXxEVE5XMS0xYEMaiRRkl7ZnG/yfiC5lMoCqIaEE0nF1poToX4OVhbuLsgoO0IlTnAgr
         dcSMCZeFaznR+jrvCv+dmQvd3sOdZcy4/d2o9aY1o111LgLQuzYeQvukBxR5CPOoYEqp
         qbaA==
X-Forwarded-Encrypted: i=1; AL+hErFCeEoiuJbzBJWgBDud29nqmBSI763yi9sCUQ0NTlgPPmq87TGF5Q9tDyFMeo1NeJ3t7odawN8QYlFk0SDPAg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9B7qvsLBY5EcpwfSORfK/f1NWzxPruS7tLduXzrB3iy6V8aTPS
	9BFo1F150pdrNtf9JJpFgAUZkJdBBDuFxFVHaB860WZdmh+kWuyeSR6L
X-Gm-Gg: AZFdTZdzFEI4yroz3l41+/174BUVe9TMcwWPvAJ0zsefHVmkUopxQDO/QHxbQ+IDmUZ
	D6KYO4K5Chhxl6wKaVXxwsyYTHWFvFIO3F2YcmtSqCKKpxv/DzWdkjUVB+UGtdJNzLEvdz60D3W
	namjL+zKjxAWiexrWnT9fkXYAR7uST2xCGIPJHH10DoQy41EBJlyditMwbXutZqqnVsdXLZknc6
	K/qZ2PXLl8O40wsQu4GNITAef32mL849Baa0BPh5AUdXvaEgYQOeMZKk4RNC34dQbNEOyO9HDxu
	UAuNxLSEsHYkC1Rt53kgx0WAjyxSspEtraNIxJZYYmOmkHz1QN5uM0xal77afHU84H9+SwgDGSF
	3osC31AYF1q5uTbVX4+PAVlKeU0nHKFRsfpFL0QGXXH9VYcKRtMYDwPgmvSHAQisJWMmm7aef7n
	cp+SsObAEDydcCMJycZpAi78CGq9FOh2c1RRpkNDa+LFaIiojZuPzS+mBZwbIb4cEkT6MVBP2XY
	IP+DqeQd3zAKeWd8OcGVcidkyG0D2bj+fh9x9pYqlO89mWoOv10cuqGklLzkqYb0kcgWLj8Ksc2
	y8eHWVyb8l7ql8zYNop8vR/mB1ukEhceXCCgni0I7pf75U7QcPvbdq5zIhAvjP74izNy
X-Received: by 2002:a05:701b:424e:20b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1b5d710d5c2mr3082777c88.31.1796410220172;
        Fri, 04 Dec 2026 10:50:20 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm9944981c88.8.2026.12.04.10.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:50:19 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] Bluetooth: btusb: Use a PM reference during QCA memory dumps
Date: Fri,  4 Dec 2026 10:50:16 -0800
Message-Id: <20261204185017.1687516-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_105021_729461_1C23D80F 
X-CRM114-Status: GOOD (  20.30  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

handle_dump_pkt_qca() calls usb_disable_autosuspend() when a QCA memory
dump starts and usb_enable_autosuspend() when it ends. Both change the
autosuspend policy that user space sets through power/control, and
their kernel-doc says that the caller must hold the udev device lock.
handle_dump_pkt_qca() runs in the receive path, from URB completion,
where that lock cannot be taken. The enable at the end is also
unconditional: after a dump, autosuspend is on even if the user set
power/control to "on" or loaded btusb with enable_autosuspend=0.

Keep the device awake with a runtime PM reference on the interface
instead, as the reset path does with BTUSB_RESET: take it with
usb_autopm_get_interface_no_resume() when the dump starts and drop it
with usb_autopm_put_interface_no_suspend() when it ends. Both may be
called in atomic context. A new BTUSB_DUMP_AWAKE flag makes sure that
the reference is taken only once, and btusb_disconnect() drops it if a
dump never completed, since the USB core does not reset the usage count
of an unbound interface.

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers.

Fixes: 20981ce2d5a5 ("Bluetooth: btusb: Add WCN6855 devcoredump support")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested; I do not have this hardware, and I
    have not observed the race myself.

 drivers/bluetooth/btusb_main.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 95398e2ca098..468415530e3e 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -1016,6 +1016,7 @@ struct btqca_data {
 #define BTUSB_HW_SSR_ACTIVE	17
 #define BTUSB_WAKEUP_BROKEN	18
 #define BTUSB_RESET		19
+#define BTUSB_DUMP_AWAKE	20
 
 #define BTUSB_PROTO_LEGACY	0x00
 #define BTUSB_PROTO_H4		0x01
@@ -3412,7 +3413,6 @@ static int handle_dump_pkt_qca(struct hci_dev *hdev, struct sk_buff *skb)
 	struct btusb_data *btdata = hci_get_drvdata(hdev);
 	struct btqca_data *btqca_data = hci_get_priv(hdev);
 	struct qca_dump_info *qca_dump_ptr = &btqca_data->qca_dump;
-	struct usb_device *udev = btdata->udev;
 
 	pkt_type = hci_skb_pkt_type(skb);
 	skip = sizeof(struct hci_event_hdr);
@@ -3444,7 +3444,12 @@ static int handle_dump_pkt_qca(struct hci_dev *hdev, struct sk_buff *skb)
 
 		skb_pull(skb, offsetof(struct qca_dump_hdr, data0));
 
-		usb_disable_autosuspend(udev);
+		/* Keep the device awake until the dump is done. This runs in
+		 * URB completion context, so hold a PM reference rather than
+		 * change the autosuspend policy, which needs the device lock.
+		 */
+		if (!test_and_set_bit(BTUSB_DUMP_AWAKE, &btdata->flags))
+			usb_autopm_get_interface_no_resume(btdata->intf);
 		bt_dev_info(hdev, "%s memdump size(%u)\n",
 			    (pkt_type == HCI_ACLDATA_PKT) ? "ACL" : "event",
 			    dump_size);
@@ -3482,8 +3487,8 @@ static int handle_dump_pkt_qca(struct hci_dev *hdev, struct sk_buff *skb)
 	return ret;
 
 out:
-	if (qca_dump_ptr->ram_dump_size)
-		usb_enable_autosuspend(udev);
+	if (test_and_clear_bit(BTUSB_DUMP_AWAKE, &btdata->flags))
+		usb_autopm_put_interface_no_suspend(btdata->intf);
 	qca_dump_ptr->ram_dump_size = 0;
 	qca_dump_ptr->ram_dump_seqno = 0;
 	clear_bit(BTUSB_HW_SSR_ACTIVE, &btdata->flags);
@@ -4893,6 +4898,10 @@ static void btusb_disconnect(struct usb_interface *intf)
 	if (test_and_clear_bit(BTUSB_RESET, &data->flags))
 		usb_autopm_put_interface_no_suspend(data->intf);
 
+	/* Drop the reference of a firmware dump that did not complete */
+	if (test_and_clear_bit(BTUSB_DUMP_AWAKE, &data->flags))
+		usb_autopm_put_interface_no_suspend(data->intf);
+
 	if (intf == data->intf) {
 		if (data->isoc)
 			usb_driver_release_interface(&btusb_driver, data->isoc);
-- 
2.25.1


